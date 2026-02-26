import '/data/models/user_model.dart';
import '../../utils/helpers/api_status.dart';

abstract class BaseAuthRepository {
  Future<ApiStatus<List<UserModel>>> fetchCurrentUser();
}
