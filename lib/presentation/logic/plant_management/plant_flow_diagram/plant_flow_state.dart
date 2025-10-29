
import 'package:elios_app/core/widgets/spider_view/energymodel.dart';

abstract class PlantFlowState {}

class PlantFlowInitial extends PlantFlowState {}

class PlantFlowLoading extends PlantFlowState {}

class PlantFlowLoaded extends PlantFlowState {
  final EnergyNode rootNode;

  PlantFlowLoaded(this.rootNode);
}

class PlantFlowError extends PlantFlowState {
  final String message;

  PlantFlowError(this.message);
}