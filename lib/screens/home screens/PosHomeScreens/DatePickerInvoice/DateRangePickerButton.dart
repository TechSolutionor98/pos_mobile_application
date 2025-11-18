import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tech_solutionor_pos/Provider/DateRangeProvider.dart';
import 'package:tech_solutionor_pos/customs/custombutton.dart';

class DateRangePickerButton extends StatelessWidget {
  const DateRangePickerButton({super.key});

  void _showCustomDatePicker(BuildContext context) {
    final dateProvider = Provider.of<DateRangeProvider>(context, listen: false);

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _dateChip(context, "Today", DateTime.now(), DateTime.now()),
                  _dateChip(context, "Yesterday", DateTime.now().subtract(const Duration(days: 1)), DateTime.now()),
                  _dateChip(context, "Last 7 Days", DateTime.now().subtract(const Duration(days: 6)), DateTime.now()),
                  _dateChip(context, "Last Month", DateTime.now().subtract(const Duration(days: 30)), DateTime.now()),
                  _dateChip(context, "Last 2 Months", DateTime.now().subtract(const Duration(days: 60)), DateTime.now()),
                  _dateChip(context, "Last 3 Months", DateTime.now().subtract(const Duration(days: 90)), DateTime.now()),
                  _dateChip(context, "Last 6 Months", DateTime.now().subtract(const Duration(days: 180)), DateTime.now()),
                  _dateChip(context, "Last Year", DateTime.now().subtract(const Duration(days: 365)), DateTime.now()),
                ],
              ),
              const SizedBox(height: 16),
              CustomButton(text: "Custom Range",
                  width: 200,
                  fontsize: 16,
                  onPressedAsync: () async {
                    final picked = await showDateRangePicker(
                      context: context,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      dateProvider.setRange(picked.start, picked.end);
                    }
                    Navigator.pop(context);
                  },
              ),
              if (dateProvider.startDate != null && dateProvider.endDate != null)
                TextButton(
                  onPressed: () {
                    dateProvider.clearRange();
                    Navigator.pop(context);
                  },
                  child: const Text("Clear Selection",style: TextStyle(color: Colors.red),),
                )
            ],
          ),
        );
      },
    );
  }

  Widget _dateChip(BuildContext context, String label, DateTime start, DateTime end) {
    return ActionChip(
      label: Text(label),
      onPressed: () {
        Provider.of<DateRangeProvider>(context, listen: false).setRange(start, end);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DateRangeProvider>(
      builder: (_, provider, __) => TextButton(
        onPressed: () => _showCustomDatePicker(context),
        child: Text(
          provider.formattedRange,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ),
    );
  }
}
