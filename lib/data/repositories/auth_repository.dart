import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/data/models/user_model.dart';
import '/domain/repositories/auth_repo.dart';
import '/utils/helpers/k_helpers.dart';
import '../../utils/helpers/api_status.dart';

final authRepoProvider = Provider<_AuthRepositoryImpl>((ref) {
  return _AuthRepositoryImpl(/* ref */);
});

class _AuthRepositoryImpl implements BaseAuthRepository {
  static const bool enabledLogs = true;
  static const String _tag = "_AuthRepositoryImpl -";

  @override
  Future<ApiStatus<List<UserModel>>> fetchCurrentUser() async {
    try {
      /// [API CALL HERE]
      KHelpers.apilog('result here',
          enabledLogs: enabledLogs, name: "$_tag fetchCurrentUser - success");
      return ApiStatus.success(data: []);
    } catch (e) {
      KHelpers.apilog('$e',
          enabledLogs: enabledLogs, name: "$_tag fetchCurrentUser - catch");
      return ApiStatus.error(error: "Something went wrong");
    }
  }
}
