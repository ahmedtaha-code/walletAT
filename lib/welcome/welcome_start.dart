import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:wallet/addcash/tapsadd/incomefile/widgetfile.dart';
import 'package:wallet/welcome/welcome_name.dart';

class WelcomeStart extends StatelessWidget {
  const WelcomeStart({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PageController(viewportFraction: 0.9, keepPage: true);

    List welcomeImge = [
      {
        "title": "Finacial minitoring",
        "txt": "Keep your incomes and expenses on track",
        "img": "images/start/financial.png",
      },
      {
        "title": "Expenses category",
        "txt": "Category make it easier to track and monitor your spending",
        "img": "images/start/category.png",
      },
      {
        "title": "Saving goal",
        "txt": "Set your first savings goal and track the savings progress",
        "img": "images/start/saving.png",
      },
      {
        "title": "Budget control",
        "txt": "Add a budget to control your spending",
        "img": "images/start/budget.png",
      },
    ];
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            SizedBox(
              height: 400,
              child: PageView.builder(
                controller: controller,
                itemCount: welcomeImge.length,
                itemBuilder: (context, index) => Container(
                  margin: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        welcomeImge[index]["img"],
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xf0000000).withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: [
                            Text(
                              welcomeImge[index]["title"],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xffffffff),
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              welcomeImge[index]["txt"],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xffffffff),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Center(
              child: SmoothPageIndicator(
                controller: controller,
                count: welcomeImge.length,
                effect: const JumpingDotEffect(
                  dotHeight: 16,
                  dotWidth: 16,
                  jumpScale: .7,
                  verticalOffset: 15,
                ),
              ),
            ),
            const SizedBox(height: 50),
            //----------------------------------------------------
            welcomeButton(false, "Get Started", () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const WelcomeName()),
              );
            }),
          ],
        ),
      ),
    );
  }
}
