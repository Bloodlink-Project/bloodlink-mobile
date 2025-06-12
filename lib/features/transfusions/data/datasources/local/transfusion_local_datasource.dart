import '../../models/transfusion_model.dart';

abstract class TransfusionLocalDatasource {
  Future<void> clear();
  Future<List<TransfusionModel>> get();
  Future<void> cache(List<TransfusionModel> appointment);
}
