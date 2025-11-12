import 'package:flutter/material.dart';

class Ex2 extends StatelessWidget {
  const Ex2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Container(
        padding: const EdgeInsets.only(
            top: 20, left: 40, right: 40, bottom: 40),
        color: Colors.grey[300],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsetsDirectional.symmetric(
                  horizontal: 0, vertical: 0),
              child: const Text(
                "Custom buttons",
                style: TextStyle(
                    color: Color.fromARGB(255, 92, 90, 90),
                    decoration: TextDecoration.none,
                    fontSize: 32,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 30),
            CustomButton(
                label: "Submit",
                icon: Icons.check,
                buttonType: ButtonType.primary,
                iconPosition: IconPosition.left),
            const SizedBox(height: 10),
            CustomButton(
                label: "Time",
                icon: Icons.access_time,
                buttonType: ButtonType.secondary,
                iconPosition: IconPosition.right),
            const SizedBox(height: 10),
            CustomButton(
              label: "Account",
              icon: Icons.person,
              buttonType: ButtonType.disabled,
            ),
          ],
        ),
      ),
    );
  }
}

enum ButtonType { primary, secondary, disabled }

enum IconPosition { left, right }

class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final ButtonType buttonType;
  final IconPosition iconPosition;

  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.buttonType = ButtonType.primary,
    this.iconPosition = IconPosition.left,
  });

  Color _getColor() {
    switch (buttonType) {
      case ButtonType.primary:
        return Colors.blue;
      case ButtonType.secondary:
        return Colors.green;
      case ButtonType.disabled:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.symmetric(horizontal: 0, vertical: 0),
      decoration: BoxDecoration(
        color: _getColor(),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconPosition == IconPosition.left) ...[
              Icon(icon, color: Colors.white, size: 24),
              SizedBox(width: 12),
            ],
            Text(
              label,
              style: TextStyle(
                  color: Colors.white,
                  decoration: TextDecoration.none,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
            if (iconPosition == IconPosition.right) ...[
              SizedBox(width: 12),
              Icon(icon, color: Colors.white, size: 24),
            ],
          ],
        ),
      ),
    );
  }
}
