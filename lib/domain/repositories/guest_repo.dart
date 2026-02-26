import '/data/models/guests_model.dart';
import '/utils/helpers/api_status.dart';

abstract class BaseGuestsListingRepository {
  Future<ApiStatus<List<GuestsModel>>> fetchGuestsListing();
}
