import 'package:flutter/material.dart';
import 'package:very_good_coffee/l10n/l10n.dart';

class RefreshCoffeeImageButton extends StatelessWidget {
  const RefreshCoffeeImageButton({
    required this.onPressed,
    super.key,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: context.l10n.randomCoffeeImageFetchNewImageTooltip,
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: onPressed,
          icon: const Icon(Icons.refresh),
          label: Text(context.l10n.randomCoffeeImageRefreshLabel),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }
}
