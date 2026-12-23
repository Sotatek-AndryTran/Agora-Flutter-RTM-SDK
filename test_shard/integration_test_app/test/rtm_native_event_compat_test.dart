import 'dart:convert';
import 'dart:typed_data';

import 'package:agora_rtm/agora_rtm.dart';
import 'package:agora_rtm/src/bindings/gen/agora_rtm_event_handler_event_impl.dart';
import 'package:flutter_test/flutter_test.dart';

/// Checks that the event decoder accepts what RTM/Iris 2.3.1 sends beyond 2.2.5.
void main() {
  bool dispatch(RtmEventHandler handler, String event, Object data) =>
      RtmEventHandlerWrapper(
        handler,
      ).handleEvent('RtmEventHandler_$event', jsonEncode(data), <Uint8List>[]);

  const errorCodesAddedAfter225 = {
    -10027: RtmErrorCode.duplicateUserId,
    -11038: RtmErrorCode.channelSubscribePermissionDenied,
    -11039: RtmErrorCode.channelPublishPermissionDenied,
    -11040: RtmErrorCode.channelSubscribeCanceled,
    -12020: RtmErrorCode.storagePermissionDenied,
    -13014: RtmErrorCode.presenceInactive,
    -13015: RtmErrorCode.presencePendingRequestCancelled,
    -13016: RtmErrorCode.presencePendingRequestExceedLimitation,
    -14010: RtmErrorCode.lockPermissionDenied,
    -15006: RtmErrorCode.historyPermissionDenied,
  };

  errorCodesAddedAfter225.forEach((value, expected) {
    // An unknown code throws while decoding, which leaves the caller's Future
    // pending forever.
    test('a result with error code $value reaches the handler', () {
      (int, RtmErrorCode)? received;
      final handled = dispatch(
        RtmEventHandler(
          onLoginResult: (requestId, code) => received = (requestId, code),
        ),
        'onLoginResult_4f46899',
        {'requestId': 7, 'errorCode': value},
      );

      expect(handled, isTrue);
      expect(received, (7, expected));
      expect(expected.value(), value);
    });
  });

  test('token expiry is reported once when 2.3.1 also sends onTokenEvent', () {
    final channels = <String>[];
    final handler = RtmEventHandler(onTokenPrivilegeWillExpire: channels.add);

    dispatch(handler, 'onTokenPrivilegeWillExpire_3a2037f', {
      'channelName': '',
    });
    dispatch(handler, 'onTokenEvent_ec6a1f1', {
      'event': {'eventType': 1},
    });

    expect(channels, ['']);
  });
}
