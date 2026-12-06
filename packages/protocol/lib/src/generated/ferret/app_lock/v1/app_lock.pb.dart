// This is a generated file - do not edit.
//
// Generated from ferret/app_lock/v1/app_lock.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

/// Whether Ferret on the sender is locked behind its own PIN. Sent without
/// expecting a reply when a session opens and whenever it locks or unlocks,
/// so a device whose owner forgot its PIN knows which paired phones and
/// tablets could approve a reset now.
class LockState extends $pb.GeneratedMessage {
  factory LockState({
    $core.bool? locked,
  }) {
    final result = LockState._();
    if (locked != null) result.locked = locked;
    return result;
  }

  LockState._();

  factory LockState.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LockState()..mergeFromBuffer(data, registry);
  factory LockState.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LockState()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LockState',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'ferret.app_lock.v1'),
      createEmptyInstance: LockState.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'locked')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LockState clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LockState copyWith(void Function(LockState) updates) =>
      super.copyWith((message) => updates(message as LockState)) as LockState;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LockState() / LockState.new instead')
  static LockState create() => LockState._();
  static $pb.GeneratedMessage $_createMessage() => LockState._();
  @$core.override
  LockState createEmptyInstance() => LockState._();
  @$core.pragma('dart2js:noInline')
  static LockState getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LockState>(LockState.$_createMessage);
  static LockState? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get locked => $_getBF(0);
  @$pb.TagNumber(1)
  set locked($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLocked() => $_has(0);
  @$pb.TagNumber(1)
  void clearLocked() => $_clearField(1);
}

/// The sender's owner forgot its Ferret PIN and asks the receiver's owner to
/// approve removing it. The receiver asks its own user, and only while Ferret
/// there is open and not locked itself, then answers with `PinResetAnswer`
/// for the same `nonce`, on the same session. Expires on the sender after
/// two minutes; a newer request replaces an older one.
class PinResetRequest extends $pb.GeneratedMessage {
  factory PinResetRequest({
    $core.List<$core.int>? nonce,
  }) {
    final result = PinResetRequest._();
    if (nonce != null) result.nonce = nonce;
    return result;
  }

  PinResetRequest._();

  factory PinResetRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PinResetRequest()..mergeFromBuffer(data, registry);
  factory PinResetRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PinResetRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PinResetRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'ferret.app_lock.v1'),
      createEmptyInstance: PinResetRequest.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PinResetRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PinResetRequest copyWith(void Function(PinResetRequest) updates) =>
      super.copyWith((message) => updates(message as PinResetRequest))
          as PinResetRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PinResetRequest() / PinResetRequest.new instead')
  static PinResetRequest create() => PinResetRequest._();
  static $pb.GeneratedMessage $_createMessage() => PinResetRequest._();
  @$core.override
  PinResetRequest createEmptyInstance() => PinResetRequest._();
  @$core.pragma('dart2js:noInline')
  static PinResetRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PinResetRequest>(
          PinResetRequest.$_createMessage);
  static PinResetRequest? _defaultInstance;

  /// 32 random bytes, new for each request.
  @$pb.TagNumber(1)
  $core.List<$core.int> get nonce => $_getN(0);
  @$pb.TagNumber(1)
  set nonce($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNonce() => $_has(0);
  @$pb.TagNumber(1)
  void clearNonce() => $_clearField(1);
}

/// The receiver's answer to a `PinResetRequest`. The sender ignores an answer
/// whose nonce isn't the one it is waiting for, that arrives on another
/// session, or that comes after the request expired.
class PinResetAnswer extends $pb.GeneratedMessage {
  factory PinResetAnswer({
    $core.List<$core.int>? nonce,
    $core.bool? approved,
  }) {
    final result = PinResetAnswer._();
    if (nonce != null) result.nonce = nonce;
    if (approved != null) result.approved = approved;
    return result;
  }

  PinResetAnswer._();

  factory PinResetAnswer.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PinResetAnswer()..mergeFromBuffer(data, registry);
  factory PinResetAnswer.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PinResetAnswer()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PinResetAnswer',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'ferret.app_lock.v1'),
      createEmptyInstance: PinResetAnswer.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OY)
    ..aOB(2, _omitFieldNames ? '' : 'approved')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PinResetAnswer clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PinResetAnswer copyWith(void Function(PinResetAnswer) updates) =>
      super.copyWith((message) => updates(message as PinResetAnswer))
          as PinResetAnswer;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PinResetAnswer() / PinResetAnswer.new instead')
  static PinResetAnswer create() => PinResetAnswer._();
  static $pb.GeneratedMessage $_createMessage() => PinResetAnswer._();
  @$core.override
  PinResetAnswer createEmptyInstance() => PinResetAnswer._();
  @$core.pragma('dart2js:noInline')
  static PinResetAnswer getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PinResetAnswer>(
          PinResetAnswer.$_createMessage);
  static PinResetAnswer? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get nonce => $_getN(0);
  @$pb.TagNumber(1)
  set nonce($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNonce() => $_has(0);
  @$pb.TagNumber(1)
  void clearNonce() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get approved => $_getBF(1);
  @$pb.TagNumber(2)
  set approved($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasApproved() => $_has(1);
  @$pb.TagNumber(2)
  void clearApproved() => $_clearField(2);
}

/// The sender gave up on its `PinResetRequest`, such as when its user tapped
/// Cancel or it expired: the receiver takes the question away.
class PinResetCancel extends $pb.GeneratedMessage {
  factory PinResetCancel({
    $core.List<$core.int>? nonce,
  }) {
    final result = PinResetCancel._();
    if (nonce != null) result.nonce = nonce;
    return result;
  }

  PinResetCancel._();

  factory PinResetCancel.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PinResetCancel()..mergeFromBuffer(data, registry);
  factory PinResetCancel.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PinResetCancel()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PinResetCancel',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'ferret.app_lock.v1'),
      createEmptyInstance: PinResetCancel.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PinResetCancel clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PinResetCancel copyWith(void Function(PinResetCancel) updates) =>
      super.copyWith((message) => updates(message as PinResetCancel))
          as PinResetCancel;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PinResetCancel() / PinResetCancel.new instead')
  static PinResetCancel create() => PinResetCancel._();
  static $pb.GeneratedMessage $_createMessage() => PinResetCancel._();
  @$core.override
  PinResetCancel createEmptyInstance() => PinResetCancel._();
  @$core.pragma('dart2js:noInline')
  static PinResetCancel getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PinResetCancel>(
          PinResetCancel.$_createMessage);
  static PinResetCancel? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get nonce => $_getN(0);
  @$pb.TagNumber(1)
  set nonce($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNonce() => $_has(0);
  @$pb.TagNumber(1)
  void clearNonce() => $_clearField(1);
}

/// The sender took the approval for `nonce` and removed its PIN. The approving
/// device tells its user so.
class PinResetDone extends $pb.GeneratedMessage {
  factory PinResetDone({
    $core.List<$core.int>? nonce,
  }) {
    final result = PinResetDone._();
    if (nonce != null) result.nonce = nonce;
    return result;
  }

  PinResetDone._();

  factory PinResetDone.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PinResetDone()..mergeFromBuffer(data, registry);
  factory PinResetDone.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PinResetDone()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PinResetDone',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'ferret.app_lock.v1'),
      createEmptyInstance: PinResetDone.$_createMessage)
    ..a<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PinResetDone clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PinResetDone copyWith(void Function(PinResetDone) updates) =>
      super.copyWith((message) => updates(message as PinResetDone))
          as PinResetDone;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PinResetDone() / PinResetDone.new instead')
  static PinResetDone create() => PinResetDone._();
  static $pb.GeneratedMessage $_createMessage() => PinResetDone._();
  @$core.override
  PinResetDone createEmptyInstance() => PinResetDone._();
  @$core.pragma('dart2js:noInline')
  static PinResetDone getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PinResetDone>(
          PinResetDone.$_createMessage);
  static PinResetDone? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get nonce => $_getN(0);
  @$pb.TagNumber(1)
  set nonce($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNonce() => $_has(0);
  @$pb.TagNumber(1)
  void clearNonce() => $_clearField(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
