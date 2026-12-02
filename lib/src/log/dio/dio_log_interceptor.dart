import 'package:ccl_core/src/log/dio/dio_logger_settings.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

class DioLogInterceptor extends TalkerDioLogger {
  DioLogInterceptor({
    super.talker,
    DioLoggerSettings super.settings = const DioLoggerSettings(),
  });
}
