import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ramadan_app_ui/pages/widgets/button_widget.dart';
import 'package:ramadan_app_ui/pages/widgets/toogle_switch_widget.dart';
import 'package:ramadan_app_ui/utils/app_assets.dart';
import 'package:ramadan_app_ui/utils/app_colors.dart';
import 'package:ramadan_app_ui/utils/app_string.dart';
import 'package:ramadan_app_ui/utils/app_styles.dart';
import 'package:ramadan_app_ui/utils/util_functionality.dart';

class TasbihCounterPage extends StatefulWidget {
  const TasbihCounterPage({super.key});

  @override
  State<TasbihCounterPage> createState() => _TasbihCounterPageState();
}

class _TasbihCounterPageState extends State<TasbihCounterPage> {
  int count = 0;
  int seconds = 0;
  Timer? _timer;
  bool isRunning = false;
  String? theme;

  final List<String> themeImages = [AppAssets.theme1, AppAssets.theme2];

  void startTimer() {
    if (isRunning) return;
    setState(() => isRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => seconds++);
    });
  }

  void stopTimer() {
    _timer?.cancel();
    setState(() => isRunning = false);
  }

  void resetAll() {
    stopTimer();
    setState(() {
      count = 0;
      seconds = 0;
      theme=null;
    });
  }

  void incrementCount() {
    if (isRunning) {
      setState(() => count++);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text(AppString.title, style: AppStyles.appBarTitle),
        backgroundColor: AppColors.rWhite,
        elevation: 0,
        titleSpacing: 0,
        leading: Image.asset(AppAssets.backArrowIcon,height: 24,width: 24,),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                color: AppColors.rGrey,
                shape: .circle,
                image: DecorationImage(image: AssetImage(AppAssets.notificationIcon))
              ),
            ),
          )
        
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  width: double.infinity,
                  height: 447,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: AppColors.rViolet,
                    image: DecorationImage(
                      image: AssetImage(theme ?? AppAssets.defaultTheme),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AppString.arabicName, style: AppStyles.arabicTitle),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.rWhite.withOpacity(0.65),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          UtilFunctionality.formatTime(seconds),
                          style: AppStyles.timerText,
                        ),
                      ),
                      const SizedBox(height: 25),
                      Text(AppString.title, style: AppStyles.mainTitleWhite),
                      const SizedBox(height: 15),
                      Text('$count', style: AppStyles.counterText),
                      const SizedBox(height: 20),
          
                      ToggleSwitch(
                        isToggled: isRunning,
                        onIncrement: incrementCount,
                      ),
          
                      const SizedBox(height: 40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomButtonWidget(
                            onTap: resetAll,
                            width: 44,
                            height: 35,
                            child:Image.asset(AppAssets.reSetIcon,height: 19,color: AppColors.rViolet,),
                          ),
                          const SizedBox(width: 34),
                          CustomButtonWidget(
                            onTap: stopTimer,
                            width: 60,
                            height: 35,
                            child: Text(
                              AppString.stop,
                              style: AppStyles.stopButtonText,
                            ),
                          ),
                          const SizedBox(width: 34),
                          CustomButtonWidget(
                            onTap: startTimer,
                            width: 44,
                            height: 35,
                            child: isRunning
                                ? Icon(
                                    Icons.pause,
                                    color: AppColors.rViolet,
                                    size: 24,
                                  )
                                : const Icon(
                                    Icons.play_arrow,
                                    color: AppColors.rViolet,
                                    size: 24,
                                  ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          
              Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 16,bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppString.addTheme, style: AppStyles.themeTitle),
                    const SizedBox(height: 10),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
          
                            childAspectRatio: 1.0,
                          ),
                      itemCount: themeImages.length,
                      itemBuilder: (BuildContext context, int index) {
                        return InkWell(
                          onTap: () {
                            setState(() {
                              theme = themeImages[index];
                            });
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.asset(
                                  themeImages[index],
                                  fit: BoxFit.cover,
                                ),
          
                                if (theme == themeImages[index])
                                  const Center(
                                    child: Icon(
                                      Icons.check_circle_outline,
                                      color: AppColors.rWhite,
                                      size: 30,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
