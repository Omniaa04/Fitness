import 'package:fitness/utils/app_assets.dart';
import 'package:fitness/utils/app_color.dart';
import 'package:flutter/material.dart';

class VideoScreen extends StatelessWidget {
  const VideoScreen({super.key});


  Widget exerciseItem(String image, String title, String time) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Image.asset(
                image,
                width: 50,
                height: 50,
                fit: BoxFit.contain,
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 50),
            ],
          ),
        ),
        Divider(height: 1, thickness: 2, color: Colors.black12),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.gradientColor1,
              AppColors.gradientColor2,
            ],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Icons.chevron_left_rounded,
                              color: Colors.white, size: 30),
                        ),
                        Spacer(),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.info_outline,
                              color: Colors.white, size: 24),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Legs Toning\nand Glutes Workout',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 30),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.timer, color: Colors.white, size: 18),
                              SizedBox(width: 6),
                              Text(
                                '68 min',
                                style:
                                TextStyle(color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.build_outlined,
                                  color: Colors.white, size: 18),
                              SizedBox(width: 6),
                              Text(
                                'Resistance band, kettle bell',
                                style:
                                TextStyle(color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                  ],
                ),
              ),

              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.fromLTRB(16, 20, 16, 0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(60),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Circuit 1: Legs Toning',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.homeTitle,
                            ),
                          ),
                          Spacer(),
                          Icon(Icons.sync,
                              color: AppColors.gradientColor1, size: 28),
                          SizedBox(width: 8),
                          Text(
                            '3 sets',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Expanded(
                        child: ListView(
                          children: [
                            exerciseItem(AppAssets.anotherside, 'Side Plank',
                                '45 Seconds'),
                            exerciseItem(
                                AppAssets.bells, 'Abs', '45 Seconds'),
                            exerciseItem(
                                AppAssets.chest, 'Chest', '60 Seconds'),
                            exerciseItem(AppAssets.climbers,
                                'Mountain climbers', '45 Seconds'),
                            exerciseItem(
                                AppAssets.glutes, 'Glutes', '45 Seconds'),
                            exerciseItem(AppAssets.squats, 'Squat jumps',
                                '60 Seconds'),
                            exerciseItem(
                                AppAssets.sumo, 'Sumo squats', '45 Seconds'),
                            exerciseItem(
                                AppAssets.jumps, 'Jumps', '45 Seconds'),
                            exerciseItem(AppAssets.jumpers, 'Jumpers',
                                '45 Seconds'),
                            exerciseItem(AppAssets.sides, 'Sides',
                                '45 Seconds'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}