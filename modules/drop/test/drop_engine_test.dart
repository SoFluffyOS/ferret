import 'dart:async';
import 'dart:io';

import 'package:core/core.dart';
import 'package:drop/drop.dart';
import 'package:engine/engine.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:protocol/protocol.dart' hide Platform;
import 'package:transport/transport.dart';

import 'support/files.dart';

void main() {
  late Directory root;
  final engines = <FerretEngine>[];

  setUp(() async {
    root = await Directory.systemTemp.createTemp('ferret_drop_engine');
  });

  tearDown(() async {
    for (final engine in engines) {
      await engine.stop();
    }

    engines.clear();
    await root.delete(recursive: true);
  });

  test(
    'two engines on loopback move a multi-chunk file over Noise',
    () async {
      final bus = _Bus();
      final laptopInbox = Directory(p.join(root.path, 'laptop'));
      final phoneInbox = Directory(p.join(root.path, 'phone'));
      final laptopDrop = DropFeature(store: folderStore(laptopInbox));
      final phoneDrop = DropFeature(store: folderStore(phoneInbox));

      Future<FerretEngine> start(String name, DropFeature drop) async {
        final engine = await FerretEngine.create(
          secrets: MemorySecretStore(),
          settings: MemorySettingsStore(),
          device: LocalDevice(
            name: name,
            platform: .PLATFORM_LINUX,
            formFactor: .FORM_FACTOR_LAPTOP,
          ),
          features: [drop],
          discovery: bus.join(),
          port: 0,
        );
        await engine.start();
        engines.add(engine);
        return engine;
      }

      final laptop = await start('Laptop', laptopDrop);
      final phone = await start('Phone', phoneDrop);
      final handle = await laptop.createPairingOffer();
      final offer = PairingCodes.parseOffer(handle.qrText);
      if (offer == null) {
        fail('The offer did not parse');
      }

      offer
        ..hosts.clear()
        ..hosts.add('127.0.0.1');
      expect(await phone.pairWithOffer(offer), isA<Paired>());
      await until(() => laptopDrop.targets.isNotEmpty);
      await phone.trustStore.rename(laptop.identity.deviceId, 'Work laptop');

      final source = await randomFile(root, 'video.mp4', 1300 * 1024);
      final sent = await laptopDrop.sendFiles(phone.identity.deviceId, [
        source.path,
      ]);
      if (sent == null) {
        fail('Nothing was sent');
      }

      await until(() => laptopDrop.registry[sent.id]?.status == .done);
      final received = phoneDrop.registry[sent.id];
      expect(received?.status, TransferStatus.done);
      expect(received?.deviceName, 'Work laptop');
      expect(
        await File(p.join(phoneInbox.path, 'video.mp4')).readAsBytes(),
        await source.readAsBytes(),
      );
    },
    timeout: const Timeout(Duration(seconds: 30)),
  );

  group('a guest that isn\'t paired', () {
    late _Bus bus;
    late DropFeature laptopDrop;
    late DropFeature phoneDrop;
    late FerretEngine laptop;
    late FerretEngine phone;
    late Directory laptopInbox;

    Future<FerretEngine> start(String name, DropFeature drop) async {
      final engine = await FerretEngine.create(
        secrets: MemorySecretStore(),
        settings: MemorySettingsStore(),
        device: LocalDevice(
          name: name,
          platform: .PLATFORM_LINUX,
          formFactor: .FORM_FACTOR_LAPTOP,
        ),
        features: [drop],
        discovery: bus.join(),
        port: 0,
      );
      await engine.start();
      engines.add(engine);
      return engine;
    }

    setUp(() async {
      bus = _Bus();
      laptopInbox = Directory(p.join(root.path, 'laptop'));
      laptopDrop = DropFeature(store: folderStore(laptopInbox));
      phoneDrop = DropFeature(
        store: folderStore(Directory(p.join(root.path, 'phone'))),
      );
      laptop = await start('Laptop', laptopDrop);
      phone = await start('Phone', phoneDrop);
    });

    Future<(Transfer, Transfer)> offerOne(String name) async {
      final window = laptopDrop.openToGuests();
      addTearDown(() => window?.close());
      await until(() => phoneDrop.guestTargets.isNotEmpty);
      expect(phoneDrop.guestTargets.single.name, 'Laptop');

      final source = await randomFile(root, name, 300 * 1024);
      final sent = await phoneDrop.sendFiles(laptop.identity.deviceId, [
        source.path,
      ]);
      if (sent == null) {
        fail('Nothing was sent');
      }

      await until(() => laptopDrop.registry[sent.id]?.needsAnswer ?? false);
      final offered = laptopDrop.registry[sent.id];
      if (offered == null) {
        fail('No offer arrived');
      }

      return (sent, offered);
    }

    test(
      'sends once after a yes, with the same code on both screens',
      () async {
        final (sent, offered) = await offerOne('photo.jpg');

        expect(offered.isGuest, isTrue);
        expect(offered.deviceName, 'Phone');
        expect(offered.guestCode, hasLength(6));
        expect(phoneDrop.registry[sent.id]?.guestCode, offered.guestCode);
        expect(laptop.trustStore.isTrusted(phone.identity.deviceId), isFalse);

        laptopDrop.answer(sent.id, accept: true);
        await until(() => laptopDrop.registry[sent.id]?.status == .done);
        expect(
          File(p.join(laptopInbox.path, 'photo.jpg')).existsSync(),
          isTrue,
        );

        await until(
          () => phone.guestSessionFor(laptop.identity.deviceId, 'drop') == null,
        );
        expect(laptop.sessions, isEmpty);
        expect(phoneDrop.canRetry(phoneDrop.registry[sent.id] ?? sent), false);
        // The connection closing afterwards leaves both sides done.
        expect(laptopDrop.registry[sent.id]?.status, TransferStatus.done);
        expect(phoneDrop.registry[sent.id]?.status, TransferStatus.done);
      },
      timeout: const Timeout(Duration(seconds: 30)),
    );

    test(
      'text, such as a link or the clipboard, goes once after a yes',
      () async {
        final window = laptopDrop.openToGuests();
        addTearDown(() => window?.close());
        await until(() => phoneDrop.guestTargets.isNotEmpty);

        final sent = await phoneDrop.sendTextToGuest(
          laptop.identity.deviceId,
          'https://example.com/recipe',
        );
        await until(() => laptopDrop.registry[sent.id]?.needsAnswer ?? false);
        final offered = laptopDrop.registry[sent.id];
        expect(offered?.isGuest, isTrue);

        laptopDrop.answer(sent.id, accept: true);
        await until(() => laptopDrop.registry[sent.id]?.status == .done);
        expect(
          laptopDrop.registry[sent.id]?.text,
          'https://example.com/recipe',
        );
        await until(
          () => phone.guestSessionFor(laptop.identity.deviceId, 'drop') == null,
        );
      },
      timeout: const Timeout(Duration(seconds: 30)),
    );

    test(
      'a no leaves nothing behind',
      () async {
        final (sent, _) = await offerOne('note.txt');

        laptopDrop.answer(sent.id, accept: false);
        await until(
          () => phoneDrop.registry[sent.id]?.status.isActive == false,
        );
        expect(laptopDrop.registry[sent.id]?.status, TransferStatus.cancelled);
        expect(File(p.join(laptopInbox.path, 'note.txt')).existsSync(), false);
      },
      timeout: const Timeout(Duration(seconds: 30)),
    );

    test(
      'a send the guest handshake turns down fails at once, never paused',
      () async {
        final tabletDrop = DropFeature(
          store: folderStore(Directory(p.join(root.path, 'tablet'))),
        );
        final tablet = await start('Tablet', tabletDrop);
        final window = laptopDrop.openToGuests();
        addTearDown(() => window?.close());
        await until(
          () =>
              phoneDrop.guestTargets.isNotEmpty &&
              tabletDrop.guestTargets.isNotEmpty,
        );
        // The tablet takes the one place.
        await tablet.visitAsGuest(laptop.identity.deviceId, 'drop');

        final source = await randomFile(root, 'late.jpg', 1024);
        final sent = await phoneDrop.sendFiles(laptop.identity.deviceId, [
          source.path,
        ]);
        final failed = phoneDrop.registry[sent?.id ?? ''];
        if (failed == null) {
          fail('No transfer');
        }

        expect(failed.status, TransferStatus.failed);
        expect(failed.failure, TransferFailure.busy);
        expect(failed.isPaused, isFalse);
        expect(phoneDrop.canRetry(failed), isFalse);
      },
      timeout: const Timeout(Duration(seconds: 30)),
    );

    test(
      'two sends to one guest each end on their own',
      () async {
        final (first, _) = await offerOne('first.jpg');
        final second = await phoneDrop.sendTextToGuest(
          laptop.identity.deviceId,
          'https://example.com/second',
        );
        await until(
          () => laptopDrop.registry[second.id]?.needsAnswer ?? false,
        );

        laptopDrop.answer(first.id, accept: false);
        await until(
          () => phoneDrop.registry[first.id]?.status.isActive == false,
        );
        laptopDrop.answer(second.id, accept: true);
        await until(() => laptopDrop.registry[second.id]?.status == .done);

        expect(phoneDrop.registry[second.id]?.status, TransferStatus.done);
        await until(
          () => phone.guestSessionFor(laptop.identity.deviceId, 'drop') == null,
        );
      },
      timeout: const Timeout(Duration(seconds: 30)),
    );
  });
}

class _Bus {
  final List<_BusDiscovery> members = [];

  Discovery join() {
    final member = _BusDiscovery(this);
    members.add(member);
    return member;
  }
}

class _BusDiscovery implements Discovery {
  _BusDiscovery(this.bus);

  final _Bus bus;
  final StreamController<DiscoveredPeer> _peers = .broadcast();
  Announce? self;

  @override
  Stream<DiscoveredPeer> get peers => _peers.stream;

  @override
  Future<void> start(Announce self) async {
    this.self = self;
    await announceNow();
  }

  @override
  Future<void> announceNow() async {
    final announce = self;
    if (announce == null) {
      return;
    }

    for (final member in bus.members) {
      if (member != this) {
        member._peers.add(
          DiscoveredPeer(announce: announce, host: '127.0.0.1'),
        );
      }
    }
  }

  @override
  Future<void> stop() async => self = null;
}
