import 'package:hooks_riverpod/hooks_riverpod.dart';

import '/data/models/guests_model.dart';
import '/data/services/api_service.dart';
import '/domain/repositories/guest_repo.dart';
import '/utils/helpers/api_status.dart';
import '/utils/helpers/k_helpers.dart';

final guestsListingRepoProvider = Provider<_GuestsListingRepositoryImpl>((ref) {
  return _GuestsListingRepositoryImpl(ref);
});

class _GuestsListingRepositoryImpl implements BaseGuestsListingRepository {
  final Ref _ref;
  _GuestsListingRepositoryImpl(this._ref);

  static const bool enabledLogs = true;
  static const String _tag = "_GuestsListingRepositoryImpl -";

  @override
  Future<ApiStatus<List<GuestsModel>>> fetchGuestsListing() async {
    return await KHelpers.executeApi<List<GuestsModel>>(
      apiTag: _tag,
      enabledLogs: enabledLogs,
      request: () =>
          _ref.read(apiServiceProvider).apicall(endPoint: "/guests/list"),
      parser: (json) {
        final model = GetGuestsModelList.fromJson(json);

        if (model.success != true) {
          throw Exception(
            model.message ?? "Business validation failed",
          );
        }
        return model.list ?? [];
      },
    );
  }

  /* @override
  Future<ApiStatus<GetGuestsModelList>> fetchGuestsListing() async {
    try {
      final response = await _ref.read(apiServiceProvider).apicall(
            endPoint: "",
          );
      KHelpers.apilog('${response.statusCode} :: ${response.data}',
          enabledLogs: enabledLogs,
          name: "$_tag fetchGuestsListing - response");

      if (response.statusCode == 200) {
        GetGuestsModelList model = GetGuestsModelList.fromJson(response.data);
        if (model.success == true) {
          KHelpers.apilog('${model.toJson()}',
              enabledLogs: enabledLogs,
              name: "$_tag fetchGuestsListing - success");
          return ApiStatus.success(data: model);
        } else {
          KHelpers.apilog('${model.toJson()}',
              enabledLogs: enabledLogs,
              name: "$_tag fetchGuestsListing - else of success");
          return ApiStatus.error(
              error: model.message ?? "Something went wrong");
        }
      } else {
        KHelpers.apilog('something wen twrong',
            enabledLogs: enabledLogs,
            name: "$_tag fetchGuestsListing - else of 200");
        return ApiStatus.error(error: "Something went wrong");
      }
    } on AuthExpiredException {
      KHelpers.apilog('$e',
          enabledLogs: enabledLogs,
          name: "$_tag fetchGuestsListing - dioexeption");
      return ApiStatus.error(error: "Something went wrong");
    } on Exception {
      KHelpers.apilog('$e',
          enabledLogs: enabledLogs,
          name: "$_tag fetchGuestsListing - exception");
      return ApiStatus.error(error: "Something went wrong");
    } catch (e) {
      KHelpers.apilog('$e',
          enabledLogs: enabledLogs, name: "$_tag fetchGuestsListing - catch");
      return ApiStatus.error(error: "Something went wrong");
    }
  } */

  /// [ONLY DUMMY DATA - CHECK API CALL BELOW THIS FUNCTION👇🏻]
  /* @override
  Future<ApiStatus<List<GuestsModel>>> fetchGuestsListing() async {
    try {
      // 1. call api, filter response - 200, success, else

      /// [dummy till any api availability]
      List<GuestsModel> result = DummySource.guestsList;
      return ApiStatus.success(data: result);
    } catch (e) {
      KHelpers.apilog('$e',
          enabledLogs: enabledLogs, name: "$_tag fetchGuestsListing - catch");
      return ApiStatus.error(error: "Something went wrong");
    }
  } */
}
