import 'dart:typed_data';

/// PBKDF2 with HMAC-SHA256 (RFC 8018), for the Ferret PIN.
///
/// `package:cryptography`'s pure Dart PBKDF2 makes new lists for every
/// round and takes about four times as long, which a PIN needs to stay
/// slow for a guesser but quick for the owner. This keeps HMAC's inner
/// and outer states from the key and runs two SHA-256 blocks a round in
/// place. Its tests check it against `package:cryptography` and RFC 7914.
abstract final class Pbkdf2Sha256 {
  static const int _blockWords = 16;
  static const int _digestWords = 8;
  static const int _blockBytes = 64;
  static const int _digestBytes = 32;
  static const int _mask = 0xFFFFFFFF;

  static const List<int> _initial = [
    0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, //
    0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19,
  ];

  static final Uint32List _rounds = Uint32List.fromList(const [
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, //
    0x923f82a4, 0xab1c5ed5, 0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3,
    0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174, 0xe49b69c1, 0xefbe4786,
    0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
    0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147,
    0x06ca6351, 0x14292967, 0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13,
    0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85, 0xa2bfe8a1, 0xa81a664b,
    0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
    0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a,
    0x5b9cca4f, 0x682e6ff3, 0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208,
    0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
  ]);

  /// [length] bytes derived from [password] and [salt] in [iterations]
  /// rounds.
  static Uint8List derive(
    List<int> password,
    List<int> salt, {
    required int iterations,
    int length = _digestBytes,
  }) {
    final key = switch (password.length > _blockBytes) {
      true => _sha256(password),
      false => password,
    };
    final inner = _padState(key, 0x36);
    final outer = _padState(key, 0x5c);
    final schedule = Uint32List(64);
    final block = Uint32List(_blockWords);
    final digest = Uint32List(_digestWords);
    final round = Uint32List(_digestWords);
    final sum = Uint32List(_digestWords);
    final result = BytesBuilder(copy: false);

    for (var index = 1; result.length < length; index++) {
      final first = _hmacMessage(inner, outer, [
        ...salt,
        (index >> 24) & 0xff,
        (index >> 16) & 0xff,
        (index >> 8) & 0xff,
        index & 0xff,
      ]);
      round.setAll(0, first);
      sum.setAll(0, first);
      for (var step = 1; step < iterations; step++) {
        _hmacDigest(inner, round, block, schedule, digest);
        _hmacDigest(outer, digest, block, schedule, round);
        for (var word = 0; word < _digestWords; word++) {
          sum[word] ^= round[word];
        }
      }
      result.add(_bytesOf(sum));
    }

    return Uint8List.sublistView(result.takeBytes(), 0, length);
  }

  /// SHA-256 state after one block of [key] XOR [pad].
  static Uint32List _padState(List<int> key, int pad) {
    final bytes = Uint8List(_blockBytes)..fillRange(0, _blockBytes, pad);
    for (var index = 0; index < key.length; index++) {
      bytes[index] = key[index] ^ pad;
    }

    final state = Uint32List.fromList(_initial);
    _compress(state, _wordsOf(bytes, 0), Uint32List(64), state);
    return state;
  }

  /// One round's HMAC half: [message] is a digest, so it fits one block
  /// after [state]'s 64 bytes.
  static void _hmacDigest(
    Uint32List state,
    Uint32List message,
    Uint32List block,
    Uint32List schedule,
    Uint32List out,
  ) {
    block
      ..setAll(0, message)
      ..[8] = 0x80000000
      ..fillRange(9, 15, 0)
      ..[15] = (_blockBytes + _digestBytes) * 8;
    _compress(state, block, schedule, out);
  }

  static Uint32List _hmacMessage(
    Uint32List inner,
    Uint32List outer,
    List<int> message,
  ) {
    final innerDigest = _sha256From(inner, message, _blockBytes);
    return _sha256From(outer, _bytesOf(innerDigest), _blockBytes);
  }

  static Uint8List _sha256(List<int> message) => _bytesOf(
    _sha256From(Uint32List.fromList(_initial), message, 0),
  );

  /// SHA-256 of [message], going on from [start] after [done] bytes.
  static Uint32List _sha256From(Uint32List start, List<int> message, int done) {
    final total = message.length + done;
    final padded = (message.length + 9 + _blockBytes - 1) ~/ _blockBytes;
    final bytes = Uint8List(padded * _blockBytes)
      ..setAll(0, message)
      ..[message.length] = 0x80;
    final bits = total * 8;
    ByteData.sublistView(bytes)
      ..setUint32(bytes.length - 8, bits ~/ 0x100000000)
      ..setUint32(bytes.length - 4, bits & _mask);
    final state = Uint32List.fromList(start);
    final schedule = Uint32List(64);
    for (var offset = 0; offset < bytes.length; offset += _blockBytes) {
      _compress(state, _wordsOf(bytes, offset), schedule, state);
    }

    return state;
  }

  static Uint32List _wordsOf(Uint8List bytes, int offset) {
    final data = ByteData.sublistView(bytes);
    return Uint32List.fromList([
      for (var word = 0; word < _blockWords; word++)
        data.getUint32(offset + word * 4),
    ]);
  }

  static Uint8List _bytesOf(Uint32List words) {
    final data = ByteData(words.length * 4);
    for (var word = 0; word < words.length; word++) {
      data.setUint32(word * 4, words[word]);
    }

    return data.buffer.asUint8List();
  }

  static void _compress(
    Uint32List state,
    Uint32List block,
    Uint32List schedule,
    Uint32List out,
  ) {
    for (var index = 0; index < _blockWords; index++) {
      schedule[index] = block[index];
    }
    for (var index = _blockWords; index < 64; index++) {
      final early = schedule[index - 15];
      final late = schedule[index - 2];
      final sigma0 =
          ((early >> 7) | (early << 25)) ^
          ((early >> 18) | (early << 14)) ^
          (early >> 3);
      final sigma1 =
          ((late >> 17) | (late << 15)) ^
          ((late >> 19) | (late << 13)) ^
          (late >> 10);
      schedule[index] =
          schedule[index - 16] + sigma0 + schedule[index - 7] + sigma1;
    }

    var a = state[0];
    var b = state[1];
    var c = state[2];
    var d = state[3];
    var e = state[4];
    var f = state[5];
    var g = state[6];
    var h = state[7];
    for (var index = 0; index < 64; index++) {
      final sum1 =
          (((e >> 6) | (e << 26)) ^
              ((e >> 11) | (e << 21)) ^
              ((e >> 25) | (e << 7))) &
          _mask;
      final choose = (e & f) ^ ((~e) & g);
      final first =
          (h + sum1 + choose + _rounds[index] + schedule[index]) & _mask;
      final sum0 =
          (((a >> 2) | (a << 30)) ^
              ((a >> 13) | (a << 19)) ^
              ((a >> 22) | (a << 10))) &
          _mask;
      final majority = (a & b) ^ (a & c) ^ (b & c);
      final second = (sum0 + majority) & _mask;
      h = g;
      g = f;
      f = e;
      e = (d + first) & _mask;
      d = c;
      c = b;
      b = a;
      a = (first + second) & _mask;
    }

    out[0] = state[0] + a;
    out[1] = state[1] + b;
    out[2] = state[2] + c;
    out[3] = state[3] + d;
    out[4] = state[4] + e;
    out[5] = state[5] + f;
    out[6] = state[6] + g;
    out[7] = state[7] + h;
  }
}
