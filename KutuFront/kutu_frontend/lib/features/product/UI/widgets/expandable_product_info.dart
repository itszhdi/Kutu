import 'package:flutter/material.dart';
import 'package:kutu_frontend/generated/l10n.dart';

class ExpandableProductSection extends StatefulWidget {
  final String title;
  final String content;
  final String? description;
  final bool isBrand;

  const ExpandableProductSection({
    super.key,
    required this.title,
    required this.content,
    this.description,
    this.isBrand = false,
  });

  @override
  State<ExpandableProductSection> createState() =>
      _ExpandableProductSectionState();
}

class _ExpandableProductSectionState extends State<ExpandableProductSection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Theme(
          data: ThemeData().copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 0,
            ),
            title: Text(
              widget.title,
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface,
                letterSpacing: 1.0,
              ),
            ),
            trailing: Icon(
              _isExpanded ? Icons.remove : Icons.add,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            onExpansionChanged: (bool expanded) {
              setState(() {
                _isExpanded = expanded;
              });
            },
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
                child: widget.isBrand
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.content,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.description ?? S.of(context).noBrandDescription,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.outline,
                              height: 1.5,
                            ),
                          ),
                        ],
                      )
                    : Text(
                        widget.content,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
