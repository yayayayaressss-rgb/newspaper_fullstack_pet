import 'package:dio/dio.dart';

// собирать  release-версию с флагами --obfuscate и --split-debug-info . Хоть как-то увеличить стоимость прокрутки

// TODO : по всем секретам проекта, стоит пройтись и скоплелировать c++ ( .so ) файл с пайткодом-ключом .

/*
Идея:  native_vault.yaml, -> генератор, и секреты компилируются в нативную библиотеку с
 многослойным шифрованием (XOR + S-box + bit rotation). В Dart через FFI, и в бинарнике Dart нет плейнтекста
*/

class DioConstants {
  static const int SEND_TIMEOUT = 5;
  static const int CONNECT_TIMEOUT = 5;
  static const String CONTENT_TYPE = 'json';
  static const String AUTH_HEADER = 'Authorization';
  static const String AUTH_SCHEME_BEARER = 'Bearer';
  static const String AUTH_SCHEME_BASIC = 'Basic';
  static const String BASE_URL = 'http://192.168.1.64:5000';
  static const String REMOTE_PATH_BASE_API = '/api/NewsApi';
  static const String REMOTE_PATH_RAW_ARTICLE = '/GetRawArt';

  const DioConstants._();
}

class DioService {
  final Dio dio = Dio();
  BaseOptions myOptions = BaseOptions(
    connectTimeout: Duration(seconds: DioConstants.CONNECT_TIMEOUT),
    sendTimeout: Duration(seconds: DioConstants.SEND_TIMEOUT),
    contentType: DioConstants.CONTENT_TYPE,
    baseUrl: DioConstants.BASE_URL,
  );

  Future<Map<String, dynamic>?> getRawNewsList({
    String? lang,
    String? country,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    final queryP = _craftQuery(
      lang: lang,
      country: country,
      fromDate: fromDate,
      toDate: toDate,
    );

    final result = await dio.get(
      DioConstants.REMOTE_PATH_BASE_API + DioConstants.REMOTE_PATH_RAW_ARTICLE,
      queryParameters: queryP,
    );
    if (result.statusCode == 200) {
      return result.data;
    } else {
      // TODO : написать базовые кастомные ошибки , подтянуть either библиотеку .
      return null;
    }
  }

  Map<String, dynamic> _craftQuery({
    String? lang,
    String? country,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return Map.fromEntries([
      MapEntry('langueage', lang ?? 'ru'),
      MapEntry('country', country ?? 'ru'),
      if (fromDate != null) MapEntry('fromDate', fromDate.toIso8601String()),
      if (toDate != null) MapEntry('toDate', toDate.toIso8601String()),
    ]);
  }
}
