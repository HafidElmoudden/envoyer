import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/models/button_variants.dart';
import 'package:envoyer/models/complaint.dart';
import 'package:envoyer/provider/filters.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/utils/dp_from_pixel.dart';
import 'package:envoyer/widgets/customs/custom_button.dart';
import 'package:envoyer/widgets/texts/head_text.dart';
import 'package:envoyer/widgets/texts/second_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FilterDialog extends StatelessWidget {
  const FilterDialog({super.key});

  bool isActive<T>(context, T value) {
    if (value is ComplaintStatus) {
      return Provider.of<FilterProvider>(context).statusFilters.contains(value);
    } else if (value is ComplaintPriority) {
      return Provider.of<FilterProvider>(context)
          .priorityFilters
          .contains(value);
    } else {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dialogHeight = getDpFromPixel(850, context);
    return Consumer<FilterProvider>(
      builder: (_, __, ___) => Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
        child: Container(
          decoration: BoxDecoration(
              color: AppColor.baseLayoutBackground,
              borderRadius: BorderRadius.circular(28)),
          width: 450,
          height: dialogHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                HeadText(text: t(context).filter),
                const SizedBox(height: 18),
                FilterSection(title: "${t(context).status} :", children: [
                  FilterItem(
                      value: ComplaintStatus.open,
                      active: isActive(context, ComplaintStatus.open)),
                  FilterItem(
                      value: ComplaintStatus.ongoing,
                      active: isActive(context, ComplaintStatus.ongoing)),
                  FilterItem(
                      value: ComplaintStatus.closed,
                      active: isActive(context, ComplaintStatus.closed)),
                ]),
                FilterSection(title: "${t(context).priority} :", children: [
                  FilterItem(
                      value: ComplaintPriority.urgent,
                      active: isActive(context, ComplaintPriority.urgent)),
                  FilterItem(
                      value: ComplaintPriority.genant,
                      active: isActive(context, ComplaintPriority.genant)),
                  FilterItem(
                      value: ComplaintPriority.tresGenant,
                      active: isActive(context, ComplaintPriority.tresGenant)),
                ]),
                const SizedBox(height: 18),
                CustomButton(
                  variant: ButtonVariants.primary,
                  title: t(context).close,
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 18),
                CustomButton(
                  variant: ButtonVariants.secondary,
                  title: t(context).clearFilters,
                  onTap: () {
                    Provider.of<FilterProvider>(context, listen: false)
                        .clearAllFilters();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FilterSection extends StatelessWidget {
  const FilterSection({
    super.key,
    required this.title,
    required this.children,
  });
  final String title;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SecondaryText(text: title, color: AppColor.black),
            const SizedBox(height: 10),
            Wrap(
              spacing: 5,
              runSpacing: 5,
              children: children,
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

class FilterItem<T> extends StatefulWidget {
  FilterItem({super.key, required this.value, this.active = false})
      : assert(value is ComplaintStatus || value is ComplaintPriority);
  bool active;
  final T value;

  @override
  State<FilterItem> createState() => _FilterItemState();
}

class _FilterItemState extends State<FilterItem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          widget.active = !widget.active;
        });
        final filterProvider =
            Provider.of<FilterProvider>(context, listen: false);
        if (widget.value is ComplaintStatus) {
          filterProvider.toggleStatusFilter(widget.value);
        } else if (widget.value is ComplaintPriority) {
          filterProvider.togglePriorityFilter(widget.value);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: widget.active ? AppColor.blackText : AppColor.whiteText,
            border: widget.active
                ? null
                : Border.all(color: AppColor.blackText, width: 1)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SecondaryText(
                text: widget.value is ComplaintStatus
                    ? complaintStatusToText(widget.value)
                    : complaintPriorityToText(widget.value),
                color: widget.active ? AppColor.whiteText : AppColor.blackText),
            const SizedBox(width: 5),
            if (widget.active)
              Icon(Icons.close, color: AppColor.whiteText, size: 16),
          ],
        ),
      ),
    );
  }
}
