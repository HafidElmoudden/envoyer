import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/widgets/texts/small_text.dart';
import 'package:flutter/material.dart';

typedef OnItemChangeFunction = void Function(String value);

class CustomDropdown extends StatefulWidget {
  const CustomDropdown(
      {super.key,
      required this.items,
      required this.label,
      this.isWhite = false,
      this.onItemChange,
      this.initialValue});
  final List<String> items;
  final String label;
  final bool? isWhite;
  final OnItemChangeFunction? onItemChange;
  final String? initialValue;
  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  String? _selectedItem;

  @override
  void initState() {
    if (widget.initialValue != null) {
      _selectedItem = widget.initialValue;
    }
    super.initState();
  }

  // @override
  // void didUpdateWidget(covariant CustomDropdown oldWidget) {
  //   super.didUpdateWidget(oldWidget);
  //   if(_selectedItem != widget.initialValue) {
  //     setState(() {
  //       _selectedItem = widget.initialValue;
  //     });
  //   }
  // }
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if(widget.items.isEmpty) return;
        showMenu(
          context: context,
          position: RelativeRect.fromLTRB(
            MediaQuery.of(context).size.width / 2 - 100,
            MediaQuery.of(context).size.height / 2 + 10,
            MediaQuery.of(context).size.width / 2 - 100,
            MediaQuery.of(context).size.height / 2 - 100,
          ),
          items: widget.items.map((e) {
            return PopupMenuItem(
              value: e,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(e),
                ],
              ),
            );
          }).toList(),
        ).then((value) {
          setState(() {
            if(value != null) {
              _selectedItem = value;
              if (widget.onItemChange != null) {
                widget.onItemChange!(value);
              }
            }
          });
        });
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: const Color.fromRGBO(186, 181, 181, 1),
          ),
          borderRadius: BorderRadius.circular(12),
          color: widget.isWhite! ? Colors.white : null,
        ),
        child: Padding(
          padding:
              const EdgeInsets.only(bottom: 5, top: 5, left: 10, right: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SmallText(
                text: widget.label,
                color: const Color.fromRGBO(105, 103, 103, 1),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      _selectedItem == null || (_selectedItem != null && _selectedItem!.isEmpty)  ? t(context).selectOption : _selectedItem ?? "",
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down_outlined),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
