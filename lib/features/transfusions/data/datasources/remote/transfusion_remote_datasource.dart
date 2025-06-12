import '../../models/transfusion_model.dart';

abstract class TransfusionRemoteDatasource {
  Future<List<TransfusionModel>> getAll(String donorId);
  Future<TransfusionModel> getById(String id);
}
