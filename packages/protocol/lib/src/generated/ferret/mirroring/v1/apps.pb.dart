// This is a generated file - do not edit.
//
// Generated from ferret/mirroring/v1/apps.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

/// Asks the phone for its launcher apps.
class AppListRequest extends $pb.GeneratedMessage {
  factory AppListRequest() => AppListRequest._();

  AppListRequest._();

  factory AppListRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppListRequest()..mergeFromBuffer(data, registry);
  factory AppListRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppListRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AppListRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'ferret.mirroring.v1'),
      createEmptyInstance: AppListRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppListRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppListRequest copyWith(void Function(AppListRequest) updates) =>
      super.copyWith((message) => updates(message as AppListRequest))
          as AppListRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AppListRequest() / AppListRequest.new instead')
  static AppListRequest create() => AppListRequest._();
  static $pb.GeneratedMessage $_createMessage() => AppListRequest._();
  @$core.override
  AppListRequest createEmptyInstance() => AppListRequest._();
  @$core.pragma('dart2js:noInline')
  static AppListRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AppListRequest>(
          AppListRequest.$_createMessage);
  static AppListRequest? _defaultInstance;
}

/// The phone's launcher apps, sorted by label.
class AppList extends $pb.GeneratedMessage {
  factory AppList({
    $core.Iterable<LauncherApp>? apps,
  }) {
    final result = AppList._();
    if (apps != null) result.apps.addAll(apps);
    return result;
  }

  AppList._();

  factory AppList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppList()..mergeFromBuffer(data, registry);
  factory AppList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AppList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AppList',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'ferret.mirroring.v1'),
      createEmptyInstance: AppList.$_createMessage)
    ..pPM<LauncherApp>(1, _omitFieldNames ? '' : 'apps',
        subBuilder: LauncherApp.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AppList copyWith(void Function(AppList) updates) =>
      super.copyWith((message) => updates(message as AppList)) as AppList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AppList() / AppList.new instead')
  static AppList create() => AppList._();
  static $pb.GeneratedMessage $_createMessage() => AppList._();
  @$core.override
  AppList createEmptyInstance() => AppList._();
  @$core.pragma('dart2js:noInline')
  static AppList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AppList>(AppList.$_createMessage);
  static AppList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<LauncherApp> get apps => $_getList(0);
}

/// One app with a launcher icon.
class LauncherApp extends $pb.GeneratedMessage {
  factory LauncherApp({
    $core.String? packageName,
    $core.String? label,
    $core.List<$core.int>? iconPng,
  }) {
    final result = LauncherApp._();
    if (packageName != null) result.packageName = packageName;
    if (label != null) result.label = label;
    if (iconPng != null) result.iconPng = iconPng;
    return result;
  }

  LauncherApp._();

  factory LauncherApp.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LauncherApp()..mergeFromBuffer(data, registry);
  factory LauncherApp.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LauncherApp()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LauncherApp',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'ferret.mirroring.v1'),
      createEmptyInstance: LauncherApp.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'packageName')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..a<$core.List<$core.int>>(
        3, _omitFieldNames ? '' : 'iconPng', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LauncherApp clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LauncherApp copyWith(void Function(LauncherApp) updates) =>
      super.copyWith((message) => updates(message as LauncherApp))
          as LauncherApp;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LauncherApp() / LauncherApp.new instead')
  static LauncherApp create() => LauncherApp._();
  static $pb.GeneratedMessage $_createMessage() => LauncherApp._();
  @$core.override
  LauncherApp createEmptyInstance() => LauncherApp._();
  @$core.pragma('dart2js:noInline')
  static LauncherApp getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LauncherApp>(
          LauncherApp.$_createMessage);
  static LauncherApp? _defaultInstance;

  /// Android's package name, such as `com.android.chrome`: what opens it.
  @$pb.TagNumber(1)
  $core.String get packageName => $_getSZ(0);
  @$pb.TagNumber(1)
  set packageName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPackageName() => $_has(0);
  @$pb.TagNumber(1)
  void clearPackageName() => $_clearField(1);

  /// The name under its icon on the phone, such as "Chrome".
  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  /// Its icon as a small PNG, about 72 pixels square. Empty when the phone
  /// couldn't draw it.
  @$pb.TagNumber(3)
  $core.List<$core.int> get iconPng => $_getN(2);
  @$pb.TagNumber(3)
  set iconPng($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIconPng() => $_has(2);
  @$pb.TagNumber(3)
  void clearIconPng() => $_clearField(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
