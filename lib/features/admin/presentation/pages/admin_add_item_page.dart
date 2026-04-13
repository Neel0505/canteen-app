import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../menu/models/menu_item.dart';
import '../../../menu/providers/menu_provider.dart';

class AdminAddItemPage extends ConsumerStatefulWidget {
  final String? itemId;
  const AdminAddItemPage({super.key, this.itemId});

  @override
  ConsumerState<AdminAddItemPage> createState() => _AdminAddItemPageState();
}

class _AdminAddItemPageState extends ConsumerState<AdminAddItemPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _imageController = TextEditingController();
  final _prepTimeController = TextEditingController(text: '10');
  final _caloriesController = TextEditingController();

  String _category = MenuCategory.snacks;
  bool _isVeg = true;
  bool _isAvailable = true;
  bool _isLoading = false;
  bool _isEdit = false;

  @override
  void initState() {
    super.initState();
    if (widget.itemId != null) {
      _isEdit = true;
      _loadItem();
    }
  }

  Future<void> _loadItem() async {
    final items = await ref.read(menuItemsProvider.future);
    final item = items.firstWhere((e) => e.id == widget.itemId);
    setState(() {
      _nameController.text = item.name;
      _descController.text = item.description;
      _priceController.text = item.price.toStringAsFixed(0);
      _imageController.text = item.imageUrl ?? '';
      _prepTimeController.text = '${item.prepTimeMinutes}';
      _caloriesController.text = item.calories != null ? '${item.calories}' : '';
      _category = item.category;
      _isVeg = item.isVeg;
      _isAvailable = item.isAvailable;
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final data = {
      'name': _nameController.text.trim(),
      'description': _descController.text.trim(),
      'price': double.parse(_priceController.text.trim()),
      'category': _category,
      'image_url': _imageController.text.trim().isEmpty
          ? null
          : _imageController.text.trim(),
      'is_veg': _isVeg,
      'is_available': _isAvailable,
      'prep_time_minutes': int.tryParse(_prepTimeController.text) ?? 10,
      'calories': _caloriesController.text.isNotEmpty
          ? int.tryParse(_caloriesController.text)
          : null,
    };

    try {
      if (_isEdit) {
        await ref
            .read(menuRepositoryProvider.notifier)
            .updateMenuItem(widget.itemId!, data);
      } else {
        data['id'] = const Uuid().v4();
        await ref.read(menuRepositoryProvider.notifier).addMenuItem(data);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isEdit ? 'Item updated!' : 'Item added to menu!'),
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _imageController.dispose();
    _prepTimeController.dispose();
    _caloriesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit Item' : 'Add Menu Item'),
        leading: BackButton(onPressed: () => context.pop()),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildField('Item Name *', _nameController,
                hint: 'e.g. Vada Pav',
                validator: (v) => v!.isEmpty ? 'Required' : null),
            const SizedBox(height: 16),
            _buildField('Description', _descController,
                hint: 'Short description of the item',
                maxLines: 2),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildField('Price (₹) *', _priceController,
                      hint: '40',
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        if (v!.isEmpty) return 'Required';
                        if (double.tryParse(v) == null) return 'Invalid';
                        return null;
                      }),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildField('Prep Time (min)', _prepTimeController,
                      hint: '10',
                      keyboardType: TextInputType.number),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildField('Image URL', _imageController,
                hint: 'https://example.com/image.jpg'),
            const SizedBox(height: 16),
            _buildField('Calories (optional)', _caloriesController,
                hint: '250',
                keyboardType: TextInputType.number),
            const SizedBox(height: 16),

            // Category
            Text(
              'Category',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.divider),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _category,
                  dropdownColor: AppTheme.surfaceVariant,
                  style: const TextStyle(color: AppTheme.textPrimary),
                  items: MenuCategory.all_categories
                      .where((c) => c != MenuCategory.all)
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => _category = v!),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Toggles
            _ToggleRow(
              label: 'Vegetarian',
              subtitle: 'Mark as veg item',
              value: _isVeg,
              activeColor: AppTheme.success,
              onChanged: (v) => setState(() => _isVeg = v),
            ),
            const SizedBox(height: 12),
            _ToggleRow(
              label: 'Available',
              subtitle: 'Show item to customers',
              value: _isAvailable,
              activeColor: AppTheme.accent,
              onChanged: (v) => setState(() => _isAvailable = v),
            ),
            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _save,
                child: _isLoading
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : Text(_isEdit ? 'Update Item' : 'Add to Menu'),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController controller, {
    String? hint,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppTheme.textSecondary,
              ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: InputDecoration(hintText: hint),
          validator: validator,
        ),
      ],
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool value;
  final Color activeColor;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.label,
    required this.subtitle,
    required this.value,
    required this.activeColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.divider, width: 0.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.titleSmall),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged, activeColor: activeColor),
        ],
      ),
    );
  }
}
