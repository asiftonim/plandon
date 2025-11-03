import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final Color borderColor;
  final Color focusBorderColor;
  final Color fillColor;
  final int maxLines;
  String? Function(String?)? validator;
  void Function(String)? onChanged;

  CustomTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.onChanged,
    this.validator,
    this.borderColor = const Color(0xFFCCC8C8),
    this.focusBorderColor = const Color(0xFF1890FF),
    this.fillColor = Colors.white,
    this.maxLines = 1,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {}); // focus change হলে rebuild হবে
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 50),
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: widget.fillColor,
        border: Border.all(
          width: 1.5,
          color: _focusNode.hasFocus
              ? widget.focusBorderColor
              : widget.borderColor,
        ),
      ),
      child: TextFormField(
        validator: widget.validator,
        focusNode: _focusNode,
        controller: widget.controller,
        onChanged: widget.onChanged,
        obscureText: widget.obscureText,
        maxLines: widget.maxLines,
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: const TextStyle(color: Color(0xFF8C8C8C)),
          prefixIcon: widget.prefixIcon != null
              ? Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: widget.prefixIcon,
                )
              : null,
          suffixIcon: widget.suffixIcon != null
              ? Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: widget.suffixIcon,
                )
              : null,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
        style: const TextStyle(color: Colors.black),
      ),
    );
  }
}

// class CustomSearchTextField extends StatefulWidget {
//   final TextEditingController controller;
//   final String hintText;
//   final Widget? prefixIcon;
//   final Widget? suffixIcon;
//   final TextInputType? keyboardType;
//   final Function(String)? onChanged;
//   final List<String>? suggestions;
//   final Function(String)? onSuggestionSelected;
//   final Color borderColor;
//   final Color focusBorderColor;
//   final Color fillColor;
//   final Widget Function(String)?
//   suggestionBuilder; // New parameter for custom widget

//   const CustomSearchTextField({
//     super.key,
//     required this.controller,
//     required this.hintText,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.keyboardType,
//     this.onChanged,
//     this.suggestions,
//     this.onSuggestionSelected,
//     this.borderColor = const Color(0xFFF3F3F3),
//     this.focusBorderColor = const Color(0xFF1890FF),
//     this.fillColor = Colors.white,
//     this.suggestionBuilder, // Optional custom builder
//   });

//   @override
//   State<CustomSearchTextField> createState() => _CustomSearchTextFieldState();
// }

// class _CustomSearchTextFieldState extends State<CustomSearchTextField> {
//   final LayerLink _layerLink = LayerLink();
//   OverlayEntry? _overlayEntry;
//   List<String> _filtered = [];
//   late FocusNode _focusNode;

//   @override
//   void initState() {
//     super.initState();
//     _focusNode = FocusNode();
//     _focusNode.addListener(() {
//       setState(() {}); // Rebuild on focus change
//       if (!_focusNode.hasFocus) {
//         _removeOverlay(); // Close suggestions when unfocused
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _focusNode.dispose();
//     _removeOverlay();
//     super.dispose();
//   }

//   void _removeOverlay() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//   }

//   void _showOverlay() {
//     _removeOverlay();

//     final renderBox = context.findRenderObject() as RenderBox;
//     final size = renderBox.size;

//     _overlayEntry = OverlayEntry(
//       builder: (context) => Positioned(
//         width: size.width,
//         child: CompositedTransformFollower(
//           link: _layerLink,
//           offset: Offset(0, size.height + 5),
//           child: Material(
//             elevation: 4,
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(8),
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   /// section title
//                   PrimaryText(
//                     text: "In your contact",
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w500,
//                     color: AppColors.secondary,
//                   ),
//                   SizedBox(height: 5.h),
//                   Divider(color: Colors.grey.withValues(alpha: 0.3)),
//                   SizedBox(height: 20.h),
//                   ListView(
//                     padding: EdgeInsets.zero,
//                     shrinkWrap: true,
//                     children: _filtered
//                         .map(
//                           (item) => widget.suggestionBuilder != null
//                               ? GestureDetector(
//                                   onTap: () {
//                                     widget.controller.text = item;
//                                     widget.onSuggestionSelected?.call(item);
//                                     _removeOverlay();
//                                     _focusNode.unfocus();
//                                   },
//                                   child: widget.suggestionBuilder!(item),
//                                 )
//                               : Row(
//                                   children: [
//                                     CircleAvatar(
//                                       radius: 27,
//                                       backgroundImage: NetworkImage(
//                                         'https://via.placeholder.com/150',
//                                       ),
//                                     ),
//                                     SizedBox(width: 8.w),
//                                     PrimaryText(
//                                       text: item,
//                                       fontWeight: FontWeight.w400,
//                                       fontSize: 18.sp,
//                                       color: AppColors.secondary,
//                                     ),
//                                   ],
//                                 ),
//                         )
//                         .toList(),
//                   ),
//                   PrimaryText(
//                     text: "Other people on Plandoon",
//                     fontSize: 12.sp,
//                     fontWeight: FontWeight.w400,
//                     color: AppColors.secondary,
//                   ),
//                   SizedBox(height: 20.h),
//                   Divider(color: Colors.grey.withValues(alpha: 0.3)),
//                   ListView(
//                     padding: EdgeInsets.zero,
//                     shrinkWrap: true,
//                     children: _filtered
//                         .map(
//                           (item) => widget.suggestionBuilder != null
//                               ? GestureDetector(
//                                   onTap: () {
//                                     widget.controller.text = item;
//                                     widget.onSuggestionSelected?.call(item);
//                                     _removeOverlay();
//                                     _focusNode.unfocus();
//                                   },
//                                   child: widget.suggestionBuilder!(item),
//                                 )
//                               : Row(
//                                   children: [
//                                     CircleAvatar(
//                                       radius: 27,
//                                       backgroundImage: NetworkImage(
//                                         'https://via.placeholder.com/150',
//                                       ),
//                                     ),
//                                     SizedBox(width: 8.w),
//                                     PrimaryText(
//                                       text: item,
//                                       fontWeight: FontWeight.w400,
//                                       fontSize: 18.sp,
//                                       color: AppColors.secondary,
//                                     ),
//                                   ],
//                                 ),
//                         )
//                         .toList(),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );

//     Overlay.of(context).insert(_overlayEntry!);
//   }

//   void _filter(String query) {
//     if (widget.suggestions == null) return;

//     if (query.isEmpty) {
//       _filtered = [];
//       _removeOverlay();
//       return;
//     }

//     _filtered = widget.suggestions!
//         .where((s) => s.toLowerCase().contains(query.toLowerCase()))
//         .toList();

//     if (_filtered.isNotEmpty) {
//       _showOverlay();
//     } else {
//       _removeOverlay();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return CompositedTransformTarget(
//       link: _layerLink,
//       child: Container(
//         constraints: const BoxConstraints(minHeight: 50),
//         width: MediaQuery.of(context).size.width,
//         padding: const EdgeInsets.symmetric(horizontal: 5),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(8),
//           color: widget.fillColor,
//           border: Border.all(
//             width: 1.5,
//             color: _focusNode.hasFocus
//                 ? widget.focusBorderColor
//                 : widget.borderColor,
//           ),
//         ),
//         child: TextField(
//           focusNode: _focusNode,
//           controller: widget.controller,
//           keyboardType: widget.keyboardType,
//           onChanged: (value) {
//             widget.onChanged?.call(value);
//             _filter(value);
//           },
//           decoration: InputDecoration(
//             hintText: widget.hintText,
//             hintStyle: const TextStyle(color: Color(0xFF8C8C8C)),
//             prefixIcon: widget.prefixIcon != null
//                 ? Padding(
//                     padding: const EdgeInsets.all(10.0),
//                     child: widget.prefixIcon,
//                   )
//                 : null,
//             suffixIcon: widget.suffixIcon != null
//                 ? Padding(
//                     padding: const EdgeInsets.all(10.0),
//                     child: widget.suffixIcon,
//                   )
//                 : null,
//             border: InputBorder.none,
//             enabledBorder: InputBorder.none,
//             focusedBorder: InputBorder.none,
//             disabledBorder: InputBorder.none,
//             isDense: true,
//             contentPadding: const EdgeInsets.symmetric(vertical: 15),
//           ),
//           style: const TextStyle(color: Colors.black),
//         ),
//       ),
//     );
//   }
// }
