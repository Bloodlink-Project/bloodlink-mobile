import '../../models/collection_center_model.dart';

abstract class CollectionCenterRemoteDatasource {
  Future<List<CollectionCenterModel>> getAll();
  Future<CollectionCenterModel> getById(String id);
}
