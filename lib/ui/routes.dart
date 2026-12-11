import 'package:material_ui/material_ui.dart';

Future<T?> pushPage<T>(BuildContext context, Widget page) =>
    Navigator.of(context).push(MaterialPageRoute<T>(builder: (_) => page));

Future<T?> replacePage<T>(BuildContext context, Widget page) =>
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute<T>(builder: (_) => page));

/// No transition: in a crisis the screen has to be there at once.
Future<T?> pushInstant<T>(BuildContext context, Widget page) =>
    Navigator.of(context).push(
      PageRouteBuilder<T>(
        pageBuilder: (_, _, _) => page,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
