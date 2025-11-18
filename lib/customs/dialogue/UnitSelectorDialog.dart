import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tech_solutionor_pos/customs/custombutton.dart';

class UnitSelectorDialog extends StatefulWidget {
  final String? selectedPrimary;
  final String? selectedSecondary;
  final Function(String primary, String secondary) onSave;

  const UnitSelectorDialog({
    super.key,
    this.selectedPrimary,
    this.selectedSecondary,
    required this.onSave,
  });

  @override
  State<UnitSelectorDialog> createState() => _UnitSelectorDialogState();
}

class _UnitSelectorDialogState extends State<UnitSelectorDialog> {
  final List<String> primaryUnits = [
    'TABLETS ( Tbs )',
    'MILLILITRE ( Ml )',
    'BUNDLES ( Bdl )',
    'BOX ( Box )',
    'SQUARE METERS ( Sqm )',
    'BAGS ( Bag )',
    'CANS ( Can )'
  ];

  final List<String> secondaryUnits = [
    'KILOGRAMS ( Kg )',
    'QUINTAL ( Qtl )',
    'BOTTLES ( Btl )',
    'PIECES ( Pcs )'
  ];

  String? selectedPrimaryUnit;
  String? selectedSecondaryUnit;

  @override
  void initState() {
    super.initState();
    selectedPrimaryUnit = widget.selectedPrimary;
    selectedSecondaryUnit = widget.selectedSecondary;
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
               width: isTablet ? 450 : 320.w,
              child: DropdownButtonFormField<String>(
                value: selectedPrimaryUnit,
                decoration: InputDecoration(
                  labelText: 'Primary Unit',
                  border: OutlineInputBorder(),
                ),
                items: primaryUnits
                    .map((unit) => DropdownMenuItem(value: unit, child: Text(unit)))
                    .toList(),
                onChanged: (value) {
                  setState(() => selectedPrimaryUnit = value);
                },
                dropdownColor: Colors.white,

              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: isTablet ? 450 : 320.w,


              child: DropdownButtonFormField<String>(
                value: selectedSecondaryUnit,
                decoration: InputDecoration(
                  labelText: 'Secondary Unit',
                  border: OutlineInputBorder(),
                ),
                items: secondaryUnits
                    .map((unit) => DropdownMenuItem(value: unit, child: Text(unit)))
                    .toList(),
                onChanged: (value) {
                  setState(() => selectedSecondaryUnit = value);
                },
                dropdownColor: Colors.white,

              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                CustomButton(
                    text: "Save",
                    width: 100,
                    onPressedAsync: ()async{
                      if (selectedPrimaryUnit != null && selectedSecondaryUnit != null) {
                        widget.onSave(selectedPrimaryUnit!, selectedSecondaryUnit!);
                        Navigator.pop(context);
                      }
                    }
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
