import 'dart:io';


void main() {
 
  const double passingGradeThreshold = 60.0; 
  const double maxScore = 100.0; 
  
  const double assignmentWeight = 0.2; 
  const double midtermWeight = 0.3; 
  const double finalExamWeight = 0.5; 
  

  stdout.write('Enter student name: ');
  String studentName = stdin.readLineSync()!;

  
  double assignmentScore = 0.0;
  while (true) {
    try {
      stdout.write('Enter Assignment score (0-100): ');
      assignmentScore = double.parse(stdin.readLineSync()!);
      if (assignmentScore < 0 || assignmentScore > maxScore) {
        throw FormatException('Score must be between 0 and 100');
      }
      break;
    } catch (e) {
      print('Invalid input! Please enter a valid score.');
    }
  }

 
  double midtermScore = 0.0;
  while (true) {
    try {
      stdout.write('Enter Midterm score (0-100): ');
      midtermScore = double.parse(stdin.readLineSync()!);
      if (midtermScore < 0 || midtermScore > maxScore) {
        throw FormatException('Score must be between 0 and 100');
      }
      break;
    } catch (e) {
      print('Invalid input! Please enter a valid score.');
    }
  }

 
  double finalExamScore = 0.0;
  while (true) {
    try {
      stdout.write('Enter Final Exam score (0-100): ');
      finalExamScore = double.parse(stdin.readLineSync()!);
      if (finalExamScore < 0 || finalExamScore > maxScore) {
        throw FormatException('Score must be between 0 and 100');
      }
      break;
    } catch (e) {
      print('Invalid input! Please enter a valid score.');
    }
  }


  double finalGrade = (assignmentScore * assignmentWeight) +
                      (midtermScore * midtermWeight) +
                      (finalExamScore * finalExamWeight);


  String result = (finalGrade >= passingGradeThreshold) ? 'Passed' : 'Failed';


  print('\n--- Student Report ---');
  print('Student: $studentName');
  print('Assignment Score: ${assignmentScore.toStringAsFixed(1)}');
  print('Midterm Score: ${midtermScore.toStringAsFixed(1)}');
  print('Final Exam Score: ${finalExamScore.toStringAsFixed(1)}');
  print('Final Grade: ${finalGrade.toStringAsFixed(1)}');
  print('Result: $result');
}

