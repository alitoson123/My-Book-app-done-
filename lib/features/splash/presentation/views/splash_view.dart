import 'package:flutter/material.dart';
import 'package:my_book_app_revission/features/home/presentation/views/home_view.dart';
import 'package:my_book_app_revission/features/splash/presentation/views/widgets/splash_widget.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late Animation<Offset> animation;
  late AnimationController controller;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    animationMethod();
    navigatorMethod();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SplashWidget(
        animation: animation,
      ),
    );
  }

  void animationMethod() {
    super.initState();
    controller =
        AnimationController(duration: const Duration(seconds: 1), vsync: this);
    animation = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(controller);

    controller.forward();
  }

  void navigatorMethod() {
    controller.addStatusListener(
      (status) {
        if (status == AnimationStatus.completed) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomeView()),
          );
        }
      },
    );
  }

/* يضيف مراقب (Listener) لحالة الأنيميشن.

كل مرة تتغير حالة الأنيميشن (dismissed, forward, completed, reverse)، يتم استدعاء هذا الكود.

2. if (status == AnimationStatus.completed)
هنا نتحقق هل الأنيميشن انتهى بالكامل أم لا.

إذا كانت الحالة completed، هذا يعني أن الأنيميشن وصل للنهاية.

3. Navigator.pushReplacement(...)
هذا السطر يقوم بـ التنقل إلى الشاشة التالية (HomeView).

pushReplacement يعني أنه يستبدل شاشة السبلاتش بالشاشة الجديدة — المستخدم لا يستطيع الرجوع إليها بالزر "رجوع". */
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
