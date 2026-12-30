import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

/// Shared primary CTA button with Scamora Emerald Green glow.
class ScamoraPrimaryButton extends StatelessWidget {
  const ScamoraPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: ScamoraRadius.button,
        boxShadow: ScamoraShadows.emeraldGlow,
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }
}
