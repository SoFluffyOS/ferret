// This is a generated file - do not edit.
//
// Generated from ferret/app_lock/v1/app_lock.proto.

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

@$core.Deprecated('Use lockStateDescriptor instead')
const LockState$json = {
  '1': 'LockState',
  '2': [
    {'1': 'locked', '3': 1, '4': 1, '5': 8, '10': 'locked'},
  ],
};

/// Descriptor for `LockState`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List lockStateDescriptor =
    $convert.base64Decode('CglMb2NrU3RhdGUSFgoGbG9ja2VkGAEgASgIUgZsb2NrZWQ=');

@$core.Deprecated('Use pinResetRequestDescriptor instead')
const PinResetRequest$json = {
  '1': 'PinResetRequest',
  '2': [
    {'1': 'nonce', '3': 1, '4': 1, '5': 12, '10': 'nonce'},
  ],
};

/// Descriptor for `PinResetRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pinResetRequestDescriptor = $convert
    .base64Decode('Cg9QaW5SZXNldFJlcXVlc3QSFAoFbm9uY2UYASABKAxSBW5vbmNl');

@$core.Deprecated('Use pinResetAnswerDescriptor instead')
const PinResetAnswer$json = {
  '1': 'PinResetAnswer',
  '2': [
    {'1': 'nonce', '3': 1, '4': 1, '5': 12, '10': 'nonce'},
    {'1': 'approved', '3': 2, '4': 1, '5': 8, '10': 'approved'},
  ],
};

/// Descriptor for `PinResetAnswer`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pinResetAnswerDescriptor = $convert.base64Decode(
    'Cg5QaW5SZXNldEFuc3dlchIUCgVub25jZRgBIAEoDFIFbm9uY2USGgoIYXBwcm92ZWQYAiABKA'
    'hSCGFwcHJvdmVk');

@$core.Deprecated('Use pinResetCancelDescriptor instead')
const PinResetCancel$json = {
  '1': 'PinResetCancel',
  '2': [
    {'1': 'nonce', '3': 1, '4': 1, '5': 12, '10': 'nonce'},
  ],
};

/// Descriptor for `PinResetCancel`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pinResetCancelDescriptor = $convert
    .base64Decode('Cg5QaW5SZXNldENhbmNlbBIUCgVub25jZRgBIAEoDFIFbm9uY2U=');

@$core.Deprecated('Use pinResetDoneDescriptor instead')
const PinResetDone$json = {
  '1': 'PinResetDone',
  '2': [
    {'1': 'nonce', '3': 1, '4': 1, '5': 12, '10': 'nonce'},
  ],
};

/// Descriptor for `PinResetDone`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pinResetDoneDescriptor =
    $convert.base64Decode('CgxQaW5SZXNldERvbmUSFAoFbm9uY2UYASABKAxSBW5vbmNl');
