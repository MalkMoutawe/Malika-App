import 'package:flutter/material.dart';
import 'package:malika/core/m_colors.dart';
import 'package:malika/core/m_text.dart';

class DeleteProduct extends StatelessWidget {
  final String productName;
  final VoidCallback onDelete;

  DeleteProduct({
    super.key,
    required this.productName,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colors = MColors();
    final styles = MText();
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );

    return AlertDialog(
      backgroundColor: colors.cardSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      title: Column(
        children: [
          Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              color: colors.mutedTaupe,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.delete_outline,
              size: 30,
              color: colors.dustyRose,
            ),
          ),
          SizedBox(height: 18),
          Text(
            'Delete Product?',
            textAlign: TextAlign.center,
            style: styles.subheading,
          ),
        ],
      ),
      content: Text(
        'Are you sure you want to delete "$productName"?',
        textAlign: TextAlign.center,
        style: styles.body.copyWith(
          color: colors.slateNeutral,
        ),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.inkCharcoal,
                  side: BorderSide(color: colors.mutedTaupe),
                  padding: EdgeInsets.symmetric(vertical: 13),
                  shape: buttonShape,
                ),
                child: Text(
                  'Cancel',
                  style: styles.button.copyWith(
                    color: colors.inkCharcoal,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  onDelete();
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 13),
                  shape: buttonShape,
                ),
                child: Text(
                  'Delete',
                  style: styles.button,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}