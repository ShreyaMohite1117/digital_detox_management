// import 'package:flutter/material.dart';
//
// class FocusScoreScreen extends StatelessWidget {
//   const FocusScoreScreen({super.key});
//
//   int calculateScore(){
//     int socialMinutes = 80;
//     int score = 100 - (socialMinutes ~/ 2);
//
//     if(score < 0) score = 0;
//
//     return score;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     int score = calculateScore();
//
//     return Scaffold(
//       appBar: AppBar(title: const Text("Focus Score")),
//
//       body: Center(
//         child: Text(
//           "$score / 100",
//           style: const TextStyle(fontSize:40,fontWeight:FontWeight.bold),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class DetoxScoreScreen extends StatefulWidget {
  const DetoxScoreScreen({super.key});

  @override
  State<DetoxScoreScreen> createState() => _DetoxScoreScreenState();
}

class _DetoxScoreScreenState extends State<DetoxScoreScreen> {

  int usageMinutes = 180; // example
  int streak = 5;

  int calculateScore(){

    int score = 100;

    /// usage penalty
    if(usageMinutes > 180){
      score -= 40;
    }else if(usageMinutes > 120){
      score -= 20;
    }

    /// streak bonus
    score += streak * 2;

    if(score > 100) score = 100;
    if(score < 0) score = 0;

    return score;
  }

  @override
  Widget build(BuildContext context){

    int score = calculateScore();

    return Scaffold(
      appBar: AppBar(title: const Text("Detox Score")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text("Your Score",style: TextStyle(fontSize:18)),

            const SizedBox(height:10),

            Text(
              "$score",
              style: const TextStyle(fontSize:50,fontWeight:FontWeight.bold),
            ),

            const SizedBox(height:10),

            Text(
              score > 80 ? "Excellent 😎"
                  : score > 50 ? "Good 👍"
                  : "Needs Improvement ⚠️",
            )
          ],
        ),
      ),
    );
  }
}