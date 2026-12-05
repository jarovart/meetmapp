import 'package:material_ui/material_ui.dart';

class EditRow extends StatelessWidget {
  final IconData icon;
  final String? label;
  final Widget child;
  final VoidCallback? onTap;

  const EditRow({
    required this.icon,
    this.label,
    required this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return buildOnTap(
      childWidgets: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 12),
        buildContent(context),
      ],
    );
  }

  Widget buildContent(BuildContext context) {
    if (label == null) {
      return Expanded(child: child);
    }

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label ?? '',
            style: TextStyle(
              color: Theme.of(context).colorScheme.secondary,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 2),
          child,
        ],
      ),
    );
  }

  Widget buildOnTap({required List<Widget> childWidgets}) {
    if (onTap != null) {
      return InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [...childWidgets, const Icon(Icons.chevron_right)],
          ),
        ),
      );
    }
    return Row(children: childWidgets);
  }
}
