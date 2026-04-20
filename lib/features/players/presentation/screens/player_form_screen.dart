// Player form screen for creating and editing players
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/database_provider.dart';
import '../../../../core/theme/app_colors.dart';

@RoutePage()
class PlayerFormScreen extends ConsumerStatefulWidget {
  final int? playerId;

  const PlayerFormScreen({super.key, this.playerId});

  @override
  ConsumerState<PlayerFormScreen> createState() => _PlayerFormScreenState();
}

class _PlayerFormScreenState extends ConsumerState<PlayerFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _jerseyNumberController = TextEditingController();
  final _phoneController = TextEditingController();

  String _selectedPosition = 'ANY';
  bool _isLoading = false;
  bool _isInitialized = false;

  bool get _isEditing => widget.playerId != null;

  static const _positions = <String, String>{
    'ANY': 'Belirsiz',
    'GK': 'Kaleci',
    'DEF': 'Defans',
    'MID': 'Orta Saha',
    'FWD': 'Forvet',
  };

  @override
  void dispose() {
    _nameController.dispose();
    _jerseyNumberController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _loadPlayer() async {
    if (!_isEditing || _isInitialized) return;

    final repository = ref.read(playerRepositoryProvider);
    final player = await repository.getById(widget.playerId!);

    if (player != null && mounted) {
      _nameController.text = player.name;
      if (player.jerseyNumber != null) {
        _jerseyNumberController.text = player.jerseyNumber.toString();
      }
      _phoneController.text = player.phone ?? '';
      setState(() {
        _selectedPosition = player.preferredPosition;
        _isInitialized = true;
      });
    }
  }

  Future<void> _savePlayer() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final repository = ref.read(playerRepositoryProvider);
      final name = _nameController.text.trim();
      final jerseyNumber = _jerseyNumberController.text.isNotEmpty
          ? int.tryParse(_jerseyNumberController.text)
          : null;
      final phone =
          _phoneController.text.trim().isNotEmpty
              ? _phoneController.text.trim()
              : null;

      if (_isEditing) {
        // Update existing player - first fetch current data to preserve stats
        final existing = await repository.getById(widget.playerId!);
        if (existing != null) {
          await repository.update(
            existing.copyWith(
              name: name,
              jerseyNumber: jerseyNumber,
              preferredPosition: _selectedPosition,
              phone: phone,
            ),
          );
        }
      } else {
        // Create new player
        await repository.create(
          name: name,
          jerseyNumber: jerseyNumber,
          preferredPosition: _selectedPosition,
          phone: phone,
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isEditing
                  ? '$name basariyla guncellendi'
                  : '$name basariyla eklendi',
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.primaryGreen,
          ),
        );
        context.router.maybePop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Hata: ${e.toString()}'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Oyuncu Duzenle' : 'Oyuncu Ekle'),
        centerTitle: true,
        actions: [
          _isLoading
              ? const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : IconButton(
                  icon: const Icon(Icons.check),
                  tooltip: 'Kaydet',
                  onPressed: _savePlayer,
                ),
        ],
      ),
      body: FutureBuilder(
        future: _loadPlayer(),
        builder: (context, snapshot) {
          if (_isEditing && !_isInitialized) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Name field
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Ad Soyad *',
                      hintText: 'Oyuncunun adini girin',
                      prefixIcon: const Icon(Icons.person_outline),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Ad soyad zorunludur';
                      }
                      if (value.trim().length < 2) {
                        return 'Ad soyad en az 2 karakter olmalidir';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Jersey number field
                  TextFormField(
                    controller: _jerseyNumberController,
                    decoration: InputDecoration(
                      labelText: 'Forma Numarasi',
                      hintText: '1-99',
                      prefixIcon: const Icon(Icons.tag),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(2),
                    ],
                    validator: (value) {
                      if (value != null && value.isNotEmpty) {
                        final number = int.tryParse(value);
                        if (number == null || number < 1 || number > 99) {
                          return 'Forma numarasi 1-99 arasinda olmalidir';
                        }
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Position dropdown
                  DropdownButtonFormField<String>(
                    initialValue: _selectedPosition,
                    decoration: InputDecoration(
                      labelText: 'Tercih Edilen Mevki',
                      prefixIcon: const Icon(Icons.sports_soccer),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: _positions.entries
                        .map(
                          (entry) => DropdownMenuItem(
                            value: entry.key,
                            child: Text(entry.value),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedPosition = value);
                      }
                    },
                  ),
                  const SizedBox(height: 16),

                  // Phone field
                  TextFormField(
                    controller: _phoneController,
                    decoration: InputDecoration(
                      labelText: 'Telefon',
                      hintText: '05XX XXX XX XX',
                      prefixIcon: const Icon(Icons.phone_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.done,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'[0-9+ ]'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Save button
                  FilledButton.icon(
                    onPressed: _isLoading ? null : _savePlayer,
                    icon: _isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.save),
                    label: Text(_isEditing ? 'Guncelle' : 'Kaydet'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
