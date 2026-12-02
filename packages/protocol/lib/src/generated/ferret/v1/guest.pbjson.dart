// This is a generated file - do not edit.
//
// Generated from ferret/v1/guest.proto.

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

@$core.Deprecated('Use guestRequestDescriptor instead')
const GuestRequest$json = {
  '1': 'GuestRequest',
  '2': [
    {
      '1': 'device',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.ferret.v1.DeviceInfo',
      '10': 'device'
    },
    {
      '1': 'feature',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.ferret.v1.FeatureSupport',
      '10': 'feature'
    },
    {'1': 'commitment', '3': 3, '4': 1, '5': 12, '10': 'commitment'},
  ],
};

/// Descriptor for `GuestRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guestRequestDescriptor = $convert.base64Decode(
    'CgxHdWVzdFJlcXVlc3QSLQoGZGV2aWNlGAEgASgLMhUuZmVycmV0LnYxLkRldmljZUluZm9SBm'
    'RldmljZRIzCgdmZWF0dXJlGAIgASgLMhkuZmVycmV0LnYxLkZlYXR1cmVTdXBwb3J0UgdmZWF0'
    'dXJlEh4KCmNvbW1pdG1lbnQYAyABKAxSCmNvbW1pdG1lbnQ=');

@$core.Deprecated('Use guestChallengeDescriptor instead')
const GuestChallenge$json = {
  '1': 'GuestChallenge',
  '2': [
    {
      '1': 'device',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.ferret.v1.DeviceInfo',
      '10': 'device'
    },
    {
      '1': 'feature',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.ferret.v1.FeatureSupport',
      '10': 'feature'
    },
    {'1': 'nonce', '3': 3, '4': 1, '5': 12, '10': 'nonce'},
  ],
};

/// Descriptor for `GuestChallenge`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List guestChallengeDescriptor = $convert.base64Decode(
    'Cg5HdWVzdENoYWxsZW5nZRItCgZkZXZpY2UYASABKAsyFS5mZXJyZXQudjEuRGV2aWNlSW5mb1'
    'IGZGV2aWNlEjMKB2ZlYXR1cmUYAiABKAsyGS5mZXJyZXQudjEuRmVhdHVyZVN1cHBvcnRSB2Zl'
    'YXR1cmUSFAoFbm9uY2UYAyABKAxSBW5vbmNl');
