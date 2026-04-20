// Takim forma rengi secici widget'i
// 16 onceden tanimli forma rengi arasindan secim yapilir
// Her renk dairesi altinda Turkce renk ismi gosterilir
// Bottom sheet icinde gosterilebilir
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Takim forma rengi secici widget.
///
/// [AppColors.jerseyColors] listesindeki 16 forma rengini
/// GridView icerisinde dairesel butonlar olarak gosterir.
/// Secili renk onay isareti (checkmark) ve vurgulu kenarlık ile belirlenir.
/// Her renk dairesinin altinda Turkce renk ismi bulunur.
///
/// [showAsBottomSheet] statik metodu ile kolayca bottom sheet olarak gosterilebilir.
class TeamColorPicker extends StatelessWidget {
  /// Secili forma rengi
  final Color selectedColor;

  /// Renk secildiginde cagrilir
  final ValueChanged<Color> onColorSelected;

  const TeamColorPicker({
    super.key,
    required this.selectedColor,
    required this.onColorSelected,
  });

  /// Bottom sheet olarak renk secici acar.
  /// Secilen renk [Future] olarak doner.
  /// Kullanici secim yapmadan kapatirsa null doner.
  static Future<Color?> showAsBottomSheet(
    BuildContext context, {
    required Color currentColor,
  }) {
    Color? selectedColor;

    return showModalBottomSheet<Color>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Surukle tutamagi (bottom sheet gosterge cizgisi)
                    Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurfaceVariant
                            .withAlpha(80),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    // Baslik
                    Text(
                      'Forma Rengi Sec',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 16),
                    // Renk secici grid
                    TeamColorPicker(
                      selectedColor: selectedColor ?? currentColor,
                      onColorSelected: (color) {
                        setState(() => selectedColor = color);
                        // Secimi hemen bildir ve kapat
                        Navigator.of(context).pop(color);
                      },
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.85, // Daire + isim icin biraz uzun
      ),
      itemCount: AppColors.jerseyColors.length,
      itemBuilder: (context, index) {
        final color = AppColors.jerseyColors[index];
        final colorName = AppColors.jerseyColorNames[index];
        final isSelected = color.toARGB32() == selectedColor.toARGB32();

        return _ColorCircleItem(
          color: color,
          colorName: colorName,
          isSelected: isSelected,
          onTap: () => onColorSelected(color),
          theme: theme,
        );
      },
    );
  }
}

/// Tek bir renk dairesi ve altindaki isim widget'i.
class _ColorCircleItem extends StatelessWidget {
  final Color color;
  final String colorName;
  final bool isSelected;
  final VoidCallback onTap;
  final ThemeData theme;

  const _ColorCircleItem({
    required this.color,
    required this.colorName,
    required this.isSelected,
    required this.onTap,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    // Beyaz ve acik renkler icin kontrast kenarlık rengi belirle
    final needsBorder = _isLightColor(color);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Renk dairesi
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? theme.colorScheme.primary
                    : needsBorder
                        ? Colors.grey.withAlpha(100)
                        : Colors.transparent,
                width: isSelected ? 3.0 : 1.0,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: theme.colorScheme.primary.withAlpha(80),
                        blurRadius: 8,
                        spreadRadius: 1,
                      ),
                    ]
                  : [
                      BoxShadow(
                        color: Colors.black.withAlpha(25),
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
            ),
            // Secili rengin uzerinde onay isareti (checkmark)
            child: isSelected
                ? Icon(
                    Icons.check,
                    color: _contrastColor(color),
                    size: 22,
                  )
                : null,
          ),

          const SizedBox(height: 4),

          // Renk ismi (Turkce)
          Text(
            colorName,
            style: theme.textTheme.labelSmall?.copyWith(
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              fontSize: 10,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  /// Rengin acik (parlak) olup olmadigini kontrol eder.
  /// Beyaz, sari gibi renkler icin kenarlık gerekir.
  bool _isLightColor(Color color) {
    // Luminance degeri 0.6'dan buyukse acik renk kabul edilir
    return color.computeLuminance() > 0.6;
  }

  /// Renk uzerindeki ikon/yazi icin kontrast renk hesaplar.
  /// Acik renkler icin koyu, koyu renkler icin beyaz doner.
  Color _contrastColor(Color color) {
    return color.computeLuminance() > 0.5
        ? Colors.black87
        : Colors.white;
  }
}
