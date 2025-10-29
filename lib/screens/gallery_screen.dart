import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_card.dart';
import '../widgets/custom_avatar.dart';
import '../widgets/custom_badge.dart';
import '../widgets/custom_chip.dart';
import '../widgets/custom_alert.dart';
import '../widgets/custom_input.dart';
import '../widgets/custom_progress.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isAlertVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galería de Componentes'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text('1. CustomButton', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          CustomButton(
            text: 'Primary',
            variant: ButtonVariant.primary,
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Primary pressed'))),
          ),
          CustomButton(
            text: 'Secondary',
            variant: ButtonVariant.secondary,
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Secondary pressed'))),
          ),
          CustomButton(
            text: 'Outlined',
            variant: ButtonVariant.outlined,
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Outlined pressed'))),
          ),
          const SizedBox(height: 20),

          const Text('2. CustomCard', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          CustomCard(
            variant: CardVariant.elevated,
            child: const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Elevated Card'),
            ),
          ),
          CustomCard(
            variant: CardVariant.outlined,
            child: const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Outlined Card'),
            ),
          ),
          CustomCard(
            variant: CardVariant.filled,
            child: const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Filled Card'),
            ),
          ),
          const SizedBox(height: 20),

          const Text('3. CustomAvatar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          CustomAvatar(variant: AvatarVariant.circular, initials: 'JD', size: 50),
          CustomAvatar(variant: AvatarVariant.rounded, initials: 'AB', size: 50),
          CustomAvatar(variant: AvatarVariant.square, initials: 'XY', size: 50),
          const SizedBox(height: 20),

          const Text('4. CustomBadge', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          CustomBadge(text: 'Info', variant: BadgeVariant.info),
          CustomBadge(text: 'Success', variant: BadgeVariant.success),
          CustomBadge(text: 'Warning', variant: BadgeVariant.warning),
          CustomBadge(text: 'Error', variant: BadgeVariant.error),
          const SizedBox(height: 20),

          const Text('5. CustomChip', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          CustomChip(label: 'Default', variant: ChipVariant.defaultChip),
          CustomChip(label: 'Outlined', variant: ChipVariant.outlined),
          CustomChip(label: 'Colored', variant: ChipVariant.colored),
          const SizedBox(height: 20),

          const Text('6. CustomAlert', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _isAlertVisible = true;
              });
            },
            child: const Text('Show Alert'),
          ),
          if (_isAlertVisible) CustomAlert(
            message: 'This is an info alert',
            variant: AlertVariant.info,
            onClose: () {
              setState(() {
                _isAlertVisible = false;
              });
            },
          ),
          const SizedBox(height: 20),

          const Text('7. CustomInput', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          CustomInput(
            hintText: 'Standard Input',
            variant: InputVariant.standard,
          ),
          CustomInput(
            hintText: 'Outlined Input',
            variant: InputVariant.outlined,
            prefixIcon: Icons.email,
          ),
          CustomInput(
            hintText: 'Filled Input',
            variant: InputVariant.filled,
            obscureText: true,
          ),
          const SizedBox(height: 20),

          const Text('8. CustomProgress', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          CustomProgress(variant: ProgressVariant.linear, value: 0.7),
          CustomProgress(variant: ProgressVariant.circular, value: null),
          CustomProgress(variant: ProgressVariant.custom, value: 0.3, color: Colors.green),
        ],
      ),
    );
  }
}