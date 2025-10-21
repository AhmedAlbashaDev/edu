
import '../modules/export_ui_imports.dart';

enum ToastType { success, error, warning }

class ToastUtil {
  static show(BuildContext context, String message,
      {ToastType type = ToastType.success, int duration = 2}) {
    final backgroundColor = type == ToastType.success
        ? AppColors.primary
        : type == ToastType.error
            ? AppColors.error
            : Colors.amber;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: AutoSizeText(
          message,
          style: const TextStyle(color: Colors.white),
        ),
        showCloseIcon: true,
        duration: Duration(seconds: duration),
        closeIconColor: Colors.white,
        backgroundColor: backgroundColor,
        margin: const EdgeInsets.all(10),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
