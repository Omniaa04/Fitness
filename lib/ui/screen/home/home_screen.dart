import 'package:fitness/ui/screen/home/video_screen.dart';
import 'package:fitness/utils/app_assets.dart';
import 'package:fitness/utils/app_color.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget exerciseCard(String image, String title) {
    return Expanded(
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Image.asset(
              image,
              fit: BoxFit.contain,
              height: 110,
              width: 150,
            ),
            Text(title),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.homeBackground,
        title: Text(
          'Training',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: AppColors.homeTitle,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.chevron_left_rounded, size: 28),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.calendar_month_outlined, size: 28),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.chevron_right_rounded, size: 28),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    "Your Program",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: AppColors.homeSubtitle,
                    ),
                  ),
                  Spacer(),
                  TextButton(
                      onPressed: () {},
                      child: Row(
                        children: [
                          Text(
                            "Details",
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w400,
                                color: AppColors.homeDetail),
                          ),
                          Icon(
                            Icons.arrow_forward,
                            size: 22,
                          )
                        ],
                      ))
                ],
              ),

              SizedBox(
                height: 18,
              ),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 22, vertical: 22),
                width: double.infinity,
                height: 220,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.gradientColor1,
                      AppColors.gradientColor2,
                    ],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(85),
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(0),
                  ),
                ),
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Next Workout',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.homeBackground,
                          ),
                        ),

                        SizedBox(height: 12),

                        Text(
                          'Legs Toning \nand Glutes Workout',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w400,
                            color: AppColors.homeBackground,
                          ),
                        ),
                        SizedBox(height: 22),
                        Row(
                          children: [
                            Icon(
                              Icons.timer,
                              color: Colors.white,
                            ),
                            Text(
                              '60 min',
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 10,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                      const VideoScreen()),
                                );
                              },
                              icon: Icon(
                                Icons.play_arrow_rounded,
                                size: 38,
                                color: AppColors.homeSubtitle,
                              ))),
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: 33,
              ),

              Container(
                clipBehavior: Clip.none,
                width: double.infinity,
                height: 170,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      AppAssets.runners,
                    ),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Transform.scale(
                      scale: 1.4,
                      child: Image.asset(AppAssets.womanrun),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'You are doing great',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Keep it up\n Stick to your plan',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w400),
                        ),
                      ],
                    )
                  ],
                ),
              ),

              SizedBox(
                height: 35,
              ),

              Text(
                'Area of focus',
                style: TextStyle(
                    color: AppColors.homeSubtitle,
                    fontWeight: FontWeight.w600,
                    fontSize: 28),
              ),

              SizedBox(
                height: 12,
              ),

              Row(
                children: [
                  exerciseCard(AppAssets.anotherside, 'Side Plank'),
                  SizedBox(width: 14),
                  exerciseCard(AppAssets.bells, 'Abs'),
                ],
              ),

              SizedBox(height: 14),

              Row(
                children: [
                  exerciseCard(AppAssets.chest, 'Chest'),
                  SizedBox(width: 14),
                  exerciseCard(AppAssets.climbers, 'Climbers'),
                ],
              ),

              SizedBox(height: 14),

              Row(
                children: [
                  exerciseCard(AppAssets.glutes, 'Glutes'),
                  SizedBox(width: 14),
                  exerciseCard(AppAssets.jumpers, 'Jumpers'),
                ],
              ),

              SizedBox(height: 14),

              Row(
                children: [
                  exerciseCard(AppAssets.sides, 'Sides'),
                  SizedBox(width: 14),
                  exerciseCard(AppAssets.jumps, 'Jumps'),
                ],
              ),

              SizedBox(height: 14),

              Row(
                children: [
                  exerciseCard(AppAssets.squats, 'Squats'),
                  SizedBox(width: 14),
                  exerciseCard(AppAssets.sumo, 'Sumo'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}