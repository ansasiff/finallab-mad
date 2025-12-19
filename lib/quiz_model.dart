class Question {
  String question;
  List<String> options;
  String answer;

  Question({required this.question, required this.options, required this.answer});
}

List<Question> questions = [
  Question(
      question: "What is the capital of France?",
      options: ["Paris", "London", "Berlin", "Madrid"],
      answer: "Paris"),
  Question(
      question: "Which programming language is used for Flutter?",
      options: ["Java", "Kotlin", "Dart", "Swift"],
      answer: "Dart"),
  Question(
      question: "Who developed Flutter?",
      options: ["Apple", "Facebook", "Google", "Microsoft"],
      answer: "Google"),
  Question(
      question: "Which one is a state management library?",
      options: ["Provider", "React", "Laravel", "Django"],
      answer: "Provider"),
];
