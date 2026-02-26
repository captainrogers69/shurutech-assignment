import 'package:flutter/foundation.dart';

class ApiEndpoints {
  // static const String _baseDevUrl = '';
  // static const String _baseStageUrl = '';
  // static const String _baseProdUrl = '';

  ///[TODO: No changes required below]
  static String baseUrl = "";

  ///[Examples below]
  // "https://${environment.subdomain}buyer-api.worldtradex.com/";
  // "https://${env.subdomain}api.digitaldocsys.in/";

  ///[TODO: Always changes the values below for dynamic changes for dev environment]
  /// [Toggle this manually in development builds only - if all false, Dev By Default]
  static const bool _useStageInDebug = false;
  static const bool _useProdInDebug = false;

  /// [Toggle this manually in Release builds only - if all false, Stage By Default]
  static const bool _useDevInRelease = false;
  static const bool _useProdInRelease = true;

  /// Environment configuration (subdomain - [stage, dev], elasticdomain - [staging, development])
  static final ({
    String subdomain,
    String elasticdomain,
  }) environment = kReleaseMode

      /// [Stage by Default in release]
      ? (
          subdomain: _useProdInRelease
              ? ""
              : _useDevInRelease
                  ? "dev-"
                  : 'stage-',
          elasticdomain: _useProdInRelease
              ? "prod"
              : _useDevInRelease
                  ? "development"
                  : 'staging',
        ) // Always stage in release
      : (
          subdomain: _useProdInDebug
              ? ""
              : _useStageInDebug
                  ? 'stage-'
                  : 'dev-',
          elasticdomain: _useProdInDebug
              ? "prod"
              : _useStageInDebug
                  ? "staging"
                  : 'development',
        ); // Default dev environment
}
