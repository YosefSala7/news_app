import 'package:flutter/material.dart';
import 'package:news_app/core/gen/assets.gen.dart';
import 'package:news_app/core/theme/app_colors.dart';

class SearchTextField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final String hintText;

  const SearchTextField({
    super.key,
    required this.controller,
    this.onChanged,
    this.hintText = 'Search',
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SizedBox(
      height: 60,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: textTheme.titleMedium,
        cursorColor: AppColors.primaryText(context),
        decoration: InputDecoration(
          constraints: const BoxConstraints(minHeight: 100, maxHeight: 100),
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 19,
          ),
          hintText: hintText,
          hintStyle: textTheme.titleMedium,
          prefixIcon: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Assets.icons.searchIcn.svg(
              color: AppColors.icon(context),
              width: 24,
            ),
          ),
          prefixIconConstraints: BoxConstraints(maxWidth: 45),
          suffixIcon: IconButton(
            onPressed: () {
              controller.clear();
            },
            icon: Icon(Icons.close, size: 24, color: AppColors.icon(context)),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          ),

          filled: true,
          fillColor: AppColors.container(context),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.border(context), width: 1),
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.border(context), width: 1),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.border(context), width: 1),
          ),
        ),
      ),
    );
  }
}
