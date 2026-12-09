import 'package:san_aa/features/home/domain/entity/category_entity.dart';
import 'package:san_aa/features/home/domain/entity/worker_entity.dart';

enum CraftsmenSortOption { highestRated, lowestPrice }

abstract class CraftsmenState {}

class CraftsmenInitial extends CraftsmenState {}

class CraftsmenLoading extends CraftsmenState {}

class CraftsmenLoaded extends CraftsmenState {
  final List<CategoryEntity> categories;
  final List<WorkerEntity> allWorkers;
  final List<WorkerEntity> filteredWorkers;
  final int? selectedCategoryId;
  final String searchQuery;
  final CraftsmenSortOption sortOption;

  CraftsmenLoaded({
    required this.categories,
    required this.allWorkers,
    required this.filteredWorkers,
    required this.selectedCategoryId,
    required this.searchQuery,
    required this.sortOption,
  });
}

class CraftsmenError extends CraftsmenState {
  final String message;

  CraftsmenError(this.message);
}
