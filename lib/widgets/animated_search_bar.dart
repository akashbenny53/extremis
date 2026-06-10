import 'package:flutter/material.dart';

class AnimatedSearchBar extends StatefulWidget {
  final Function(String) onChanged;

  const AnimatedSearchBar({super.key, required this.onChanged});

  @override
  State<AnimatedSearchBar> createState() => _AnimatedSearchBarState();
}

class _AnimatedSearchBarState extends State<AnimatedSearchBar>
    with SingleTickerProviderStateMixin {
  bool isExpanded = false;

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),

      curve: Curves.easeInOut,

      width: isExpanded ? 230 : 58,

      height: 58,

      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,

        borderRadius: BorderRadius.circular(30),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.18 : 0.06),

            blurRadius: 18,

            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
              setState(() {
                isExpanded = !isExpanded;

                if (!isExpanded) {
                  controller.clear();

                  widget.onChanged("");
                }
              });
            },

            child: Container(
              width: 58,
              height: 58,

              alignment: Alignment.center,

              child: Icon(
                isExpanded ? Icons.close : Icons.search,

                color: Theme.of(context).textTheme.bodyLarge?.color,
                size: 28,
              ),
            ),
          ),

          if (isExpanded)
            Expanded(
              child: TextField(
                controller: controller,

                autofocus: false,

                onChanged: widget.onChanged,

                decoration: const InputDecoration(
                  hintText: "Search tasks...",

                  border: InputBorder.none,
                ),

                style: TextStyle(
                  fontSize: 16,

                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
