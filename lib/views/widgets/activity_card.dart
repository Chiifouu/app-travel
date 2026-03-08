import 'package:flutter/material.dart';
import '../../models/activity.model.dart';

class ActivityCard extends StatelessWidget {
  final Activity activity;
  final VoidCallback updateChecked;

  const ActivityCard({
    super.key,
    required this.activity,
    required this.updateChecked,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(backgroundImage: AssetImage(activity.image)),
      title: Text(activity.name),
      subtitle: Text(activity.city),
      trailing: Checkbox(
        value: activity.checked,
        tristate: true,
        onChanged: (e) => updateChecked(),
        activeColor: Colors.black,
        checkColor: Colors.red,
      ),
    );
  }
}
