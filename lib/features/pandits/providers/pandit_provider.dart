import 'package:flutter/foundation.dart';
import '../../../core/models/pandit_model.dart';
import '../../../core/services/mock_data_service.dart';

class PanditProvider extends ChangeNotifier {
  final _service = MockDataService.instance;

  List<PanditModel> _all = [];
  List<PanditModel> _filtered = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  bool _isLoading = false;

  static const List<String> categories = [
    'All',
    'Vedic',
    'Astrology',
    'Vastu',
  ];

  List<PanditModel> get pandits => _filtered;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    _all = await _service.getPandits();
    _applyFilters();
    _isLoading = false;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
    notifyListeners();
  }

  void setSearch(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    var result = _all;

    if (_selectedCategory != 'All') {
      result = result
          .where((p) => p.services.any((s) =>
              s.toLowerCase().contains(_selectedCategory.toLowerCase())))
          .toList();
    }

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result
          .where((p) => p.name.toLowerCase().contains(q))
          .toList();
    }

    _filtered = result;
  }
}
