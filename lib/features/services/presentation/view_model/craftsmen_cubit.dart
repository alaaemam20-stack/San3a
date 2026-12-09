import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:san_aa/features/home/domain/entity/category_entity.dart';
import 'package:san_aa/features/home/domain/entity/worker_entity.dart';
import 'package:san_aa/features/services/domain/repo/services_repository.dart';
import 'package:san_aa/features/services/presentation/view_model/craftsmen_state.dart';

@injectable
class CraftsmenCubit extends Cubit<CraftsmenState> {
  final ServicesRepository repository;

  List<CategoryEntity> _categories = const [];
  List<WorkerEntity> _allWorkers = const [];
  int? _selectedCategoryId;
  String _searchQuery = '';
  CraftsmenSortOption _sortOption = CraftsmenSortOption.highestRated;

  CraftsmenCubit(this.repository) : super(CraftsmenInitial());

  Future<void> loadCraftsmen({int? initialCategoryId}) async {
    _selectedCategoryId = initialCategoryId;
    emit(CraftsmenLoading());

    final result = await repository.getCraftsmenData();
    if (isClosed) return;

    result.fold((failure) => emit(CraftsmenError(failure.message)), (bundle) {
      _categories = bundle.categories;
      _allWorkers = bundle.workers;
      _emitFiltered();
    });
  }

  void selectCategory(int? categoryId) {
    _selectedCategoryId = categoryId;
    if (state is CraftsmenLoaded) {
      _emitFiltered();
    }
  }

  void updateSearchQuery(String query) {
    _searchQuery = query;
    if (state is CraftsmenLoaded) {
      _emitFiltered();
    }
  }

  void updateSortOption(CraftsmenSortOption option) {
    _sortOption = option;
    if (state is CraftsmenLoaded) {
      _emitFiltered();
    }
  }

  void _emitFiltered() {
    final normalizedQuery = _searchQuery.trim().toLowerCase();

    final filtered = _allWorkers.where((worker) {
      final matchesCategory =
          _selectedCategoryId == null ||
          worker.categoryId == _selectedCategoryId;
      final matchesQuery =
          normalizedQuery.isEmpty ||
          worker.name.toLowerCase().contains(normalizedQuery) ||
          worker.job.toLowerCase().contains(normalizedQuery) ||
          worker.address.toLowerCase().contains(normalizedQuery);
      return matchesCategory && matchesQuery;
    }).toList();

    switch (_sortOption) {
      case CraftsmenSortOption.highestRated:
        filtered.sort((a, b) => b.rate.compareTo(a.rate));
      case CraftsmenSortOption.lowestPrice:
        filtered.sort((a, b) => a.price.compareTo(b.price));
    }

    emit(
      CraftsmenLoaded(
        categories: _categories,
        allWorkers: _allWorkers,
        filteredWorkers: filtered,
        selectedCategoryId: _selectedCategoryId,
        searchQuery: _searchQuery,
        sortOption: _sortOption,
      ),
    );
  }
}
