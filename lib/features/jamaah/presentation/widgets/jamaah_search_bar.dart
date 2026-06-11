import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../providers/search_provider.dart';

class JamaahSearchBar extends ConsumerStatefulWidget {
  const JamaahSearchBar({super.key});

  @override
  ConsumerState<JamaahSearchBar> createState() => _JamaahSearchBarState();
}

class _JamaahSearchBarState extends ConsumerState<JamaahSearchBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      style: AppTextStyles.bodyMedium,
      decoration: InputDecoration(
        hintText: 'Cari nama atau NIK...',
        hintStyle: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.textLight,
        ),
        prefixIcon: const Icon(Icons.search, color: AppColors.textLight),
        suffixIcon: _controller.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear, color: AppColors.textLight),
                onPressed: () {
                  _controller.clear();
                  ref.read(searchQueryProvider.notifier).clear();
                },
              )
            : null,
      ),
      onChanged: (val) {
        setState(() {});
        ref.read(searchQueryProvider.notifier).update(val);
      },
    );
  }
}
