import 'package:flutter_test/flutter_test.dart';
import 'package:rxdart/subjects.dart';
import 'package:template_flutter/networks/rx_base.dart';

class _TestRx extends RxResponseInt<Map<String, dynamic>> {
  _TestRx({
    required super.empty,
    required super.dataFetcher,
  });

  @override
  dynamic handleErrorWithReturn(dynamic error) {
    dataFetcher.sink.addError(error);
    return false;
  }
}

void main() {
  group('RxResponseInt', () {
    late BehaviorSubject<Map<String, dynamic>> subject;
    late _TestRx rx;

    setUp(() {
      subject = BehaviorSubject<Map<String, dynamic>>();
      rx = _TestRx(empty: <String, dynamic>{}, dataFetcher: subject);
    });

    tearDown(() {
      rx.dispose();
    });

    test('emits data on handleSuccessWithReturn and resets on clean()', () async {
      final payload = <String, dynamic>{'success': true, 'count': 5};

      rx.handleSuccessWithReturn(payload);
      expect(subject.value, equals(payload));

      rx.clean();
      expect(subject.value, equals(<String, dynamic>{}));
    });

    test('emits error into stream on handleErrorWithReturn', () async {
      expectLater(subject.stream, emitsError('Network down'));

      final result = rx.handleErrorWithReturn('Network down');
      expect(result, isFalse);
    });
  });
}
