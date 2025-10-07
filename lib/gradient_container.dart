import 'package:first_app/dice_roller.dart';
import 'package:flutter/material.dart';

//const acts like final, another advantage of using const infront of a variable name, that means its locked at the point of compiling
const startAlignment = Alignment.topLeft;
const endAlignment = Alignment.bottomRight;

//final startAlignment = Alignment.topLeft;// but uae const instead of final wherever makes sense
// const startAlignment = getAlignment();-- cannot be used here hence understanding diff btw cosnt and final is crucial
class GradientContainer extends StatelessWidget {
  //stateful for data change when ui should change stateless widget doesnt chnage any data
  //GradientContainer({key}) : super(key: key);
  const GradientContainer(this.color1, this.color2, {super.key});
  const GradientContainer.purple({super.key})
    : color1 = Colors.deepPurple,
      color2 = Colors.indigo;
  final Color color1;
  final Color color2;
  //lists in finals can still be editted

  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color1, color2],
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(child: DiceRoller()),
    );
  }
}
