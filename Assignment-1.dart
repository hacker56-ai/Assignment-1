import 'dart:io';

String getFullGradeMessage (double score) {
  if (score >= 80) return "Great, You got A+";
  else if (score >= 70) return "Good, You got A";
  else if (score >= 60) return "You got A-";
  else if (score >= 50) return "You got B+";
  else if (score >= 40) return "You got B-";
  else return "So sad. You are fail😢";
}

String getShortGrade (double score) {
  if (score >= 80) return "A+";
  else if (score >= 70) return "A";
  else if (score >= 60) return "A-";
  else if (score >= 50) return "B+";
  else if (score >= 40) return "B-";
  else return "F";
}

void main(){
  List<Map<String, dynamic>> students = [];  // for store student information

//  for use input

  while(true) {
    print("\n ---- Add Student Information----");

    stdout.write("Student name: ");
    String name = stdin.readLineSync()!.trim();

    String studentID;

    // loop for unique id && user input

    while(true){
      stdout.write("Student ID: ");
      studentID = stdin.readLineSync()!.trim();
      if (students.any((student) => student['StudentID'] == studentID)) {
        print(" This ID is already used! Please enter another ID.");
      } else {
        break;
      }
    }

    double score;

    // score input
    while(true){
      stdout.write("Enter the student score (0-100): ");
      String input = stdin.readLineSync()!.trim();
      score = double.tryParse(input) ?? -1;
      if (score >= 0 && score <= 100) {
        break;
      } else {
        print(" Invalid input! Enter score between 0-100!");
      }
    }

    String fullGradeMessage = getFullGradeMessage(score);
    String shortGrade = getShortGrade(score);

    print(" $fullGradeMessage (Score: $score) ");

    // Map for adding list
    students.add({
      'name': name,
      'StudentID': studentID,
      'score': score,
      'grade': shortGrade,
    });


    // Asking for more input
    String choice;
    while(true){
      stdout.write("\n Do you like to add more student? (yes/no): ");
      choice = stdin.readLineSync()!.trim().toLowerCase();
      if (choice == 'yes' || choice == 'no'){
        break;
      }else{
        print("Invalid choice. Please enter 'yes' or 'no' only.");
      }
    }

    if (choice == 'no'){
      break;
    }

  }

  // showing output
  if (students.isEmpty) {
    print("\n  No student information found. Program exiting.");
    return;
  }

  print("\n" + "=" * 50);
  print("           Student Results Summary ");
  print("=" * 50);

  students.sort((a, b) => b['score'].compareTo(a['score']));

  print("List sorted by score (highest to lowest):");
  print("-" * 50);

  for (var student in students) {
    print("Name: ${student['name']}, ID: ${student['StudentID']}, Score: ${student['score']}, Grade: ${student['grade']}");
  }

  print("-" * 50);

  // information summary
  String maxScoreName = students[0]['name'];
  double maxScore = students[0]['score'];
  String minScoreName = students[students.length - 1]['name'];
  double minScore = students[students.length - 1]['score'];

  print("\nTotal Student Number : ${students.length}");
  print("Highest Score      : $maxScore ( $maxScoreName)");
  print("Lowest Score       : $minScore ( $minScoreName)");

  print("=" * 50);
}