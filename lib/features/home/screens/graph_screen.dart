import 'package:cally_app/core/theme/app_colors.dart';
import 'package:cally_app/core/theme/app_fonts.dart';
import 'package:cally_app/features/home/screens/drawer_widget.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class GraphScreen extends StatelessWidget {
  const GraphScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer:  const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildHeader(),
            _buildStatsCard(),
            const SizedBox(height: 24),
            // _buildGoalsList(),
            const SizedBox(height: 100,),
            _buildStartButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      // decoration: BoxDecoration(
      //   color: Colors.white,
      //   borderRadius: BorderRadius.circular(20),
      //   boxShadow: [
      //     BoxShadow(
      //       color: AppColors.shadowLight.withOpacity(0.1),
      //       blurRadius: 20,
      //       offset: const Offset(0, 4),
      //     ),
      //   ],
      // ),
      child: Column(
        spacing: 100,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                width: 1,
                color: AppColors.border
              )
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(
                      'Test List',
                      style: AppFonts.titleMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          '50',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          ' CALLS',
                          style: AppFonts.caption.copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child:Text('S',style: TextStyle(color: Colors.white,fontSize: 27,fontWeight: FontWeight.bold),) ,
                )
              ],
            ),
          ),

          SizedBox(
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(300, 200),
                  painter: CircularChartPainter(),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('Pending', '28', AppColors.orange, 'Calls'),
              _buildStatItem('Done', '22', AppColors.whatsapp, 'Calls'),
              _buildStatItem('Schedule', '09', AppColors.blue, 'Calls'),
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Builder(
            builder: (context) {
              return IconButton(
                icon: const Icon(Icons.menu, color: Colors.black, size: 28),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              );
            },
          ),
          Text(
            'Dashboard',
            style: AppFonts.titleMedium.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.support_agent_rounded, color: Colors.black, size: 24), onPressed: () {  },

          ),
          IconButton(
            icon: const Icon(Icons.notifications_active_outlined, color: Colors.black, size: 24),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color, String month) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withAlpha(29),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(40)),
              border: Border.fromBorderSide(
                BorderSide(
                  color: color,
                  width: 2,
                ),
              ),

            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppFonts.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              Row(
                spacing: 4,
                children: [
                  Text(
                    value,
                    style: AppFonts.titleLarge.copyWith(
                      fontWeight: FontWeight.w700,
                      textBaseline: TextBaseline.alphabetic,
                    ),
                  ),
                  Text(
                    month,
                    style: AppFonts.caption.copyWith(
                      color: AppColors.textLight,
                      textBaseline: TextBaseline.alphabetic,

                    ),
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  // Widget _buildGoalsList() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //         children: [
  //           Text(
  //             'My Goals',
  //             style: AppFonts.titleSmall.copyWith(
  //               fontWeight: FontWeight.w600,
  //             ),
  //           ),
  //           TextButton(
  //             onPressed: () {},
  //             child: Text(
  //               'See All',
  //               style: AppFonts.labelSmall.copyWith(
  //                 color: AppColors.primary,
  //                 fontWeight: FontWeight.w600,
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //       const SizedBox(height: 16),
  //       // _buildGoalItem(
  //       //   'Complete 100 calls',
  //       //   50,
  //       //   100,
  //       //   AppColors.primary,
  //       // ),
  //       // const SizedBox(height: 12),
  //       // _buildGoalItem(
  //       //   'Make 50 follow-ups',
  //       //   30,
  //       //   50,
  //       //   AppColors.success,
  //       // ),
  //       // const SizedBox(height: 12),
  //       // _buildGoalItem(
  //       //   'Schedule 20 meetings',
  //       //   15,
  //       //   20,
  //       //   AppColors.orange,
  //       // ),
  //     ],
  //   );
  // }

  // Widget _buildGoalItem(String title, int current, int target, Color color) {
  //   double progress = current / target;
  //
  //   return Container(
  //     padding: const EdgeInsets.all(16),
  //     decoration: BoxDecoration(
  //       color: AppColors.cardBackground,
  //       borderRadius: BorderRadius.circular(12),
  //       border: Border.all(color: AppColors.border),
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Expanded(
  //               child: Text(
  //                 title,
  //                 style: AppFonts.bodyLarge.copyWith(
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //             ),
  //             Text(
  //               '$current/$target',
  //               style: AppFonts.labelMedium.copyWith(
  //                 color: color,
  //                 fontWeight: FontWeight.w600,
  //               ),
  //             ),
  //           ],
  //         ),
  //         const SizedBox(height: 12),
  //         ClipRRect(
  //           borderRadius: BorderRadius.circular(8),
  //           child: LinearProgressIndicator(
  //             value: progress,
  //             backgroundColor: AppColors.border,
  //             valueColor: AlwaysStoppedAnimation<Color>(color),
  //             minHeight: 8,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildStartButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          'Start Calling Now',
          style: AppFonts.button.copyWith(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class CircularChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    paint.color = AppColors.primary;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      math.pi * 0.7,
      false,
      paint,
    );

    paint.color = AppColors.purple;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2 + math.pi * 0.7,
      math.pi * 0.55,
      false,
      paint,
    );

    paint.color = AppColors.orange;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2 + math.pi * 1.25,
      math.pi * 0.75,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


