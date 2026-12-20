// This is a generated file - do not edit.
//
// Generated from ferret/notifications/v1/notifications.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// What a notification is about, from its Android category.
class NotificationKind extends $pb.ProtobufEnum {
  static const NotificationKind NOTIFICATION_KIND_UNSPECIFIED =
      NotificationKind._(
          0, _omitEnumNames ? '' : 'NOTIFICATION_KIND_UNSPECIFIED');

  /// A media player's controls.
  static const NotificationKind NOTIFICATION_KIND_MEDIA =
      NotificationKind._(1, _omitEnumNames ? '' : 'NOTIFICATION_KIND_MEDIA');

  /// A call, ringing or under way.
  static const NotificationKind NOTIFICATION_KIND_CALL =
      NotificationKind._(2, _omitEnumNames ? '' : 'NOTIFICATION_KIND_CALL');

  /// Turn-by-turn directions.
  static const NotificationKind NOTIFICATION_KIND_NAVIGATION =
      NotificationKind._(
          3, _omitEnumNames ? '' : 'NOTIFICATION_KIND_NAVIGATION');

  /// A download, upload or other long task with a progress bar.
  static const NotificationKind NOTIFICATION_KIND_PROGRESS =
      NotificationKind._(4, _omitEnumNames ? '' : 'NOTIFICATION_KIND_PROGRESS');

  /// A background service that keeps running, such as a VPN.
  static const NotificationKind NOTIFICATION_KIND_SERVICE =
      NotificationKind._(5, _omitEnumNames ? '' : 'NOTIFICATION_KIND_SERVICE');

  /// An alarm or a timer.
  static const NotificationKind NOTIFICATION_KIND_ALARM =
      NotificationKind._(6, _omitEnumNames ? '' : 'NOTIFICATION_KIND_ALARM');

  /// A stopwatch or a workout.
  static const NotificationKind NOTIFICATION_KIND_STOPWATCH =
      NotificationKind._(
          7, _omitEnumNames ? '' : 'NOTIFICATION_KIND_STOPWATCH');

  static const $core.List<NotificationKind> values = <NotificationKind>[
    NOTIFICATION_KIND_UNSPECIFIED,
    NOTIFICATION_KIND_MEDIA,
    NOTIFICATION_KIND_CALL,
    NOTIFICATION_KIND_NAVIGATION,
    NOTIFICATION_KIND_PROGRESS,
    NOTIFICATION_KIND_SERVICE,
    NOTIFICATION_KIND_ALARM,
    NOTIFICATION_KIND_STOPWATCH,
  ];

  static final $core.List<NotificationKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static NotificationKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const NotificationKind._(super.value, super.name);
}

/// Which apps the source mirrors.
class AppFilter extends $pb.ProtobufEnum {
  /// Sent by sources that predate the filter: they mirror `allowed_packages`
  /// only, as `APP_FILTER_ONLY`.
  static const AppFilter APP_FILTER_UNSPECIFIED =
      AppFilter._(0, _omitEnumNames ? '' : 'APP_FILTER_UNSPECIFIED');

  /// Every app.
  static const AppFilter APP_FILTER_ALL =
      AppFilter._(1, _omitEnumNames ? '' : 'APP_FILTER_ALL');

  /// Every app except `excluded_packages`.
  static const AppFilter APP_FILTER_ALL_EXCEPT =
      AppFilter._(2, _omitEnumNames ? '' : 'APP_FILTER_ALL_EXCEPT');

  /// Only `allowed_packages`.
  static const AppFilter APP_FILTER_ONLY =
      AppFilter._(3, _omitEnumNames ? '' : 'APP_FILTER_ONLY');

  static const $core.List<AppFilter> values = <AppFilter>[
    APP_FILTER_UNSPECIFIED,
    APP_FILTER_ALL,
    APP_FILTER_ALL_EXCEPT,
    APP_FILTER_ONLY,
  ];

  static final $core.List<AppFilter?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static AppFilter? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AppFilter._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
