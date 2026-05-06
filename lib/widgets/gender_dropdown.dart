import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class GenderDropdown extends StatefulWidget {
  final void Function(String?) onChanged;
  final String? value;

  const GenderDropdown({
    super.key,
    required this.onChanged,
    this.value,
  });

  @override
  State<GenderDropdown> createState() => _GenderDropdownState();
}

class _GenderDropdownState extends State<GenderDropdown> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.mediumGrey,
        borderRadius: BorderRadius.circular(4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: widget.value,
          isExpanded: true,
          dropdownColor: AppTheme.mediumGrey,
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppTheme.lightGrey),
          hint: const Text(
            'GENDER',
            style: TextStyle(
              color: AppTheme.lightGrey,
              fontSize: 12,
              letterSpacing: 1.5,
            ),
          ),
          items: const [
            DropdownMenuItem(
              value: 'male',
              child: Text(
                'LAKI-LAKI',
                style: TextStyle(
                  color: AppTheme.white,
                  fontSize: 13,
                  letterSpacing: 1,
                ),
              ),
            ),
            DropdownMenuItem(
              value: 'female',
              child: Text(
                'PEREMPUAN',
                style: TextStyle(
                  color: AppTheme.white,
                  fontSize: 13,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
          onChanged: widget.onChanged,
        ),
      ),
    );
  }
}