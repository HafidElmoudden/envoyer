import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/widgets/texts/small_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatefulWidget {
  CustomTextField(
      {super.key,
      required this.label,
      this.isPassword,
      this.isMultiLines = false,
      this.isWhite = false,
      this.readOnly = false,
      this.value,
      this.textController,
      this.validator,
      this.nbrLines});
  String label;
  bool? isPassword;
  bool isMultiLines;
  bool? isWhite;
  bool readOnly;
  String? value;
  TextEditingController? textController;
  final Function(String?)? validator;
  int? nbrLines;
  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late TextEditingController inputController;
  final FocusNode _focusNode = FocusNode();
  bool isShow = false;
  bool hasBeenFocused = false;
  @override
  void dispose() {
    inputController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    if (widget.textController != null) {
      inputController = widget.textController!;
    } else {
      inputController = TextEditingController(text: widget.value ?? "");
    }

    if (widget.isPassword == true) {
      setState(() {
        isShow = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!widget.readOnly) {
          SystemChannels.textInput.invokeMethod('TextInput.show');
          FocusScope.of(context).requestFocus(_focusNode);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color.fromRGBO(186, 181, 181, 1)),
          borderRadius: BorderRadius.circular(12),
          color: widget.isWhite! ? AppColor.textFieldWhiteState : null,
        ),
        child: Padding(
          padding:
              const EdgeInsets.only(bottom: 13, top: 5, left: 10, right: 10),
          child: Stack(
            alignment: Alignment.centerRight,
            children: [
              Positioned(
                bottom: 0,
                right: 0,
                child: Visibility(
                  visible: widget.isPassword == true,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isShow = !isShow;
                      });
                    },
                    child: isShow == true
                        ? Icon(Icons.visibility, color: AppColor.blackText)
                        : Icon(Icons.visibility_off, color: AppColor.blackText),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SmallText(
                    text: widget.label,
                    color: AppColor.textFieldLabelColor,
                  ),
                  ValueListenableBuilder(
                    valueListenable: inputController,
                    builder: (context, TextEditingValue value, __) =>
                        TextFormField(
                      obscureText: isShow,
                      autofocus: false,
                      focusNode: _focusNode,
                      controller: inputController,
                      keyboardType:
                          widget.isMultiLines ? TextInputType.multiline : null,
                      minLines: widget.isMultiLines ? widget.nbrLines ?? 4 : null,
                      maxLines: widget.isMultiLines ? null : 1,
                      cursorColor: AppColor.black,
                      cursorHeight: 20,
                      style: TextStyle(color: AppColor.blackText),
                      readOnly: widget.readOnly,
                      onChanged: (_) => setState(() => {}),
                      onTap: () {
                        if (!hasBeenFocused) {
                          setState(() {
                            hasBeenFocused = true;
                          });
                        }
                      },
                      decoration: InputDecoration(
                        errorText: widget.readOnly != true &&
                                widget.validator != null &&
                                hasBeenFocused
                            ? widget.validator?.call(value.text)
                            : null,
                        isDense: true,
                        enabledBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                        focusedBorder: InputBorder.none,
                        border: InputBorder.none,
                        filled: false,
                      ),
                      validator: widget.validator as String? Function(String?)?,
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
