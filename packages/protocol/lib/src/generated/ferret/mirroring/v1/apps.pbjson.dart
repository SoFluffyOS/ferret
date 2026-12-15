// This is a generated file - do not edit.
//
// Generated from ferret/mirroring/v1/apps.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use appListRequestDescriptor instead')
const AppListRequest$json = {
  '1': 'AppListRequest',
};

/// Descriptor for `AppListRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appListRequestDescriptor =
    $convert.base64Decode('Cg5BcHBMaXN0UmVxdWVzdA==');

@$core.Deprecated('Use appListDescriptor instead')
const AppList$json = {
  '1': 'AppList',
  '2': [
    {
      '1': 'apps',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.ferret.mirroring.v1.LauncherApp',
      '10': 'apps'
    },
  ],
};

/// Descriptor for `AppList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List appListDescriptor = $convert.base64Decode(
    'CgdBcHBMaXN0EjQKBGFwcHMYASADKAsyIC5mZXJyZXQubWlycm9yaW5nLnYxLkxhdW5jaGVyQX'
    'BwUgRhcHBz');

@$core.Deprecated('Use launcherAppDescriptor instead')
const LauncherApp$json = {
  '1': 'LauncherApp',
  '2': [
    {'1': 'package_name', '3': 1, '4': 1, '5': 9, '10': 'packageName'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'icon_png', '3': 3, '4': 1, '5': 12, '10': 'iconPng'},
  ],
};

/// Descriptor for `LauncherApp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List launcherAppDescriptor = $convert.base64Decode(
    'CgtMYXVuY2hlckFwcBIhCgxwYWNrYWdlX25hbWUYASABKAlSC3BhY2thZ2VOYW1lEhQKBWxhYm'
    'VsGAIgASgJUgVsYWJlbBIZCghpY29uX3BuZxgDIAEoDFIHaWNvblBuZw==');
