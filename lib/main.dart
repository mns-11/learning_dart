// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:nativewrappers/_internal/vm/lib/ffi_native_type_patch.dart';
import 'dart:io';

class mathQuestion {
  String question;
  double answer;


  mathQuestion(
    
    {
    required this.question,
    required this.answer,
  }
  
  );
}

getanswer(String msg){
  print(msg);
  var answer = double.tryParse(stdin.readLineSync()!);//tryParse يستخدم في حالة ماحطيت له قيمة  فيعتبر الناتج  صفر ..
  return answer;
}

void main(List<String> args) {

  var questions = [
    mathQuestion(question: "what is result 5+3", answer: 8.0),
    mathQuestion(question: "what is result 5+3", answer: 8.0),
    mathQuestion(question: "what is result 10-2", answer: 8.0),
    mathQuestion(question: "what is result 4*2", answer: 8.0),
    mathQuestion(question: "what is result 16/2", answer: 8.0),
    mathQuestion(question: "what is result 2^3", answer: 8.0),
    mathQuestion(question: "what is result 24%5", answer: 4.0)
  ];

  for (var element in questions) {
    var userAnswer = getanswer(element.question);
     print("your answer is: $userAnswer");
    if(userAnswer==element.answer){
     print("correct answer");
      
    }else{
      print("incorrect answer, correct answer is: ${element.answer}");
    }
    

    
  }
}


