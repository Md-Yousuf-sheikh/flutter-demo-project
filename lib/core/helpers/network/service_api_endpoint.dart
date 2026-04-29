import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../utils/constants.dart';
import '../../utils/enums/environment_enum.dart';

final serviceApi = _ServiceApiEndpoint.instance;

class _ServiceApiEndpoint {
  _ServiceApiEndpoint._internal();
  static final _ServiceApiEndpoint _instance = _ServiceApiEndpoint._internal();
  static _ServiceApiEndpoint get instance => _instance;

  String get baseUrl => switch (environment) {
    Environment.production => '${dotenv.get('PROD_URL')}/api',
    Environment.staging => '${dotenv.get('STAGE_URL')}/api',
    Environment.development => '${dotenv.get('STAGE_URL')}/api',
  };

  // Endpoints
}
