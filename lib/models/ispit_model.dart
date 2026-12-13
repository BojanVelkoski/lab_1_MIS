class Ispit{
  // Креирајте класа Exam со следните полиња:
  // Име на предмет (String)
  // Датум и време (DateTime)
  // Простории (List<String>)
  int id;
  String ime;
  DateTime dateTime;
  List<String> prostorii;

  Ispit({required this.id, required this.ime, required this.dateTime, required this.prostorii});
}