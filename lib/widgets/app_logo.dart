import 'package:flutter/material.dart';

/// Logo do app. Se a imagem não existir, mostra um ícone no lugar.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 120});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.2),
      child: Image.asset(
        'assets/images/Logo_ToDo.jpg',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Icon(
          Icons.check_circle,
          size: size * 0.75,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
