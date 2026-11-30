String tag({
  required String name, 
           String grade = 'B'
  })=>'$name($grade)';

double area(double w, double h)=> w * h;
bool isPass(int score)=> score >= 50;

void main() {
  print(isPass(72));
  print(area(3, 4));
  print(tag(name: 'Sunny'));
  print(tag(name: 'Chompoo', grade: 'A'));
  print(tag(grade: 'A+', name: 'Chorpor'));
}