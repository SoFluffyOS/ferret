// This is a generated file - do not edit.
//
// Generated from ferret/v1/guest.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'device.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

/// Sharing once with a device that isn't paired. Only while the answerer
/// takes guests (Announce.takes_guests), and only for one feature, such as
/// "drop". Nothing is saved: no key, no trust. Like pairing by comparing
/// codes, both screens show the same six digits so the person receiving can
/// tell the sender in front of them from someone in between.
///
/// Step 1, requester (feature "pairing"): who it is, the one feature it
/// wants, and SHA-256 of its 16-byte nonce.
class GuestRequest extends $pb.GeneratedMessage {
  factory GuestRequest({
    $0.DeviceInfo? device,
    $0.FeatureSupport? feature,
    $core.List<$core.int>? commitment,
  }) {
    final result = GuestRequest._();
    if (device != null) result.device = device;
    if (feature != null) result.feature = feature;
    if (commitment != null) result.commitment = commitment;
    return result;
  }

  GuestRequest._();

  factory GuestRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GuestRequest()..mergeFromBuffer(data, registry);
  factory GuestRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GuestRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuestRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ferret.v1'),
      createEmptyInstance: GuestRequest.$_createMessage)
    ..aOM<$0.DeviceInfo>(1, _omitFieldNames ? '' : 'device',
        subBuilder: $0.DeviceInfo.$_createMessage)
    ..aOM<$0.FeatureSupport>(2, _omitFieldNames ? '' : 'feature',
        subBuilder: $0.FeatureSupport.$_createMessage)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'commitment', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuestRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuestRequest copyWith(void Function(GuestRequest) updates) =>
      super.copyWith((message) => updates(message as GuestRequest))
          as GuestRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GuestRequest() / GuestRequest.new instead')
  static GuestRequest create() => GuestRequest._();
  static $pb.GeneratedMessage $_createMessage() => GuestRequest._();
  @$core.override
  GuestRequest createEmptyInstance() => GuestRequest._();
  @$core.pragma('dart2js:noInline')
  static GuestRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GuestRequest>(
          GuestRequest.$_createMessage);
  static GuestRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $0.DeviceInfo get device => $_getN(0);
  @$pb.TagNumber(1)
  set device($0.DeviceInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDevice() => $_has(0);
  @$pb.TagNumber(1)
  void clearDevice() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.DeviceInfo ensureDevice() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.FeatureSupport get feature => $_getN(1);
  @$pb.TagNumber(2)
  set feature($0.FeatureSupport value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFeature() => $_has(1);
  @$pb.TagNumber(2)
  void clearFeature() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.FeatureSupport ensureFeature() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.List<$core.int> get commitment => $_getN(2);
  @$pb.TagNumber(3)
  set commitment($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCommitment() => $_has(2);
  @$pb.TagNumber(3)
  void clearCommitment() => $_clearField(3);
}

/// Step 2, answerer (feature "pairing"): who it is and its own 16-byte
/// nonce. A device that doesn't take guests right now answers with a
/// PairingResponse whose result is PAIRING_RESULT_REJECTED instead.
class GuestChallenge extends $pb.GeneratedMessage {
  factory GuestChallenge({
    $0.DeviceInfo? device,
    $0.FeatureSupport? feature,
    $core.List<$core.int>? nonce,
  }) {
    final result = GuestChallenge._();
    if (device != null) result.device = device;
    if (feature != null) result.feature = feature;
    if (nonce != null) result.nonce = nonce;
    return result;
  }

  GuestChallenge._();

  factory GuestChallenge.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GuestChallenge()..mergeFromBuffer(data, registry);
  factory GuestChallenge.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GuestChallenge()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GuestChallenge',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'ferret.v1'),
      createEmptyInstance: GuestChallenge.$_createMessage)
    ..aOM<$0.DeviceInfo>(1, _omitFieldNames ? '' : 'device',
        subBuilder: $0.DeviceInfo.$_createMessage)
    ..aOM<$0.FeatureSupport>(2, _omitFieldNames ? '' : 'feature',
        subBuilder: $0.FeatureSupport.$_createMessage)
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuestChallenge clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GuestChallenge copyWith(void Function(GuestChallenge) updates) =>
      super.copyWith((message) => updates(message as GuestChallenge))
          as GuestChallenge;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GuestChallenge() / GuestChallenge.new instead')
  static GuestChallenge create() => GuestChallenge._();
  static $pb.GeneratedMessage $_createMessage() => GuestChallenge._();
  @$core.override
  GuestChallenge createEmptyInstance() => GuestChallenge._();
  @$core.pragma('dart2js:noInline')
  static GuestChallenge getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GuestChallenge>(
          GuestChallenge.$_createMessage);
  static GuestChallenge? _defaultInstance;

  @$pb.TagNumber(1)
  $0.DeviceInfo get device => $_getN(0);
  @$pb.TagNumber(1)
  set device($0.DeviceInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDevice() => $_has(0);
  @$pb.TagNumber(1)
  void clearDevice() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.DeviceInfo ensureDevice() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.FeatureSupport get feature => $_getN(1);
  @$pb.TagNumber(2)
  set feature($0.FeatureSupport value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFeature() => $_has(1);
  @$pb.TagNumber(2)
  void clearFeature() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.FeatureSupport ensureFeature() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.List<$core.int> get nonce => $_getN(2);
  @$pb.TagNumber(3)
  set nonce($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNonce() => $_has(2);
  @$pb.TagNumber(3)
  void clearNonce() => $_clearField(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
