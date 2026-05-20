import 'package:flutter/foundation.dart';
import '../../../core/models/mantra_model.dart';
import '../../../core/services/mock_data_service.dart';

const _categoryMeta = [
  {'id': 'morning-prayers', 'name': 'Morning Prayers', 'displayCount': 24},
  {'id': 'festival-pujas', 'name': 'Festival Pujas', 'displayCount': 42},
  {'id': 'navagraha-shanti', 'name': 'Navagraha Shanti', 'displayCount': 9},
  {'id': 'daily-chants', 'name': 'Daily Chants', 'displayCount': 15},
];

class MantraProvider extends ChangeNotifier {
  final _service = MockDataService.instance;

  List<MantraModel> _all = [];
  List<MantraCategory> _categories = [];
  List<MantraModel> _searchResults = [];
  String _searchQuery = '';
  bool _isLoading = false;

  List<MantraCategory> get categories => _categories;
  List<MantraModel> get searchResults => _searchResults;
  bool get isLoading => _isLoading;
  bool get isSearching => _searchQuery.isNotEmpty;

  Future<void> load() async {
    if (_all.isNotEmpty) return;
    _isLoading = true;
    notifyListeners();
    _all = await _service.getMantras();
    _buildCategories();
    _isLoading = false;
    notifyListeners();
  }

  void _buildCategories() {
    _categories = _categoryMeta.map((meta) {
      final id = meta['id'] as String;
      final name = meta['name'] as String;
      final displayCount = meta['displayCount'] as int;
      final mantras = _all.where((m) => m.categoryId == id).toList();
      return MantraCategory(
        id: id,
        name: name,
        displayCount: displayCount,
        mantras: mantras,
      );
    }).toList();
  }

  void setSearch(String query) {
    _searchQuery = query;
    if (query.isEmpty) {
      _searchResults = [];
    } else {
      final q = query.toLowerCase();
      _searchResults = _all
          .where(
            (m) =>
                m.title.toLowerCase().contains(q) ||
                m.category.toLowerCase().contains(q),
          )
          .toList();
    }
    notifyListeners();
  }

  MantraModel? getById(String id) {
    try {
      return _all.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }
}
