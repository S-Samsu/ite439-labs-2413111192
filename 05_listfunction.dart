void main(){
  final score = [82, 91, 75,68];
  final price = [120, 45, 300];
  final nums = [3, 8, 12, 51];

  //หาค่ามากสุดของตัวแปร nums(list) โดยใช้ฟังก์ชัน reduce
  final maxV = nums.reduce((a,b)=> a > b ? a:b);
  print(maxV);

  final total = nums.reduce((a,b)=> a + b);
  print(total);

  final sales = price.map((p)=> p * 0.9).toList();
  print(sales);

  final passed = score.where((s)=> s >= 80).toList();
  print(passed);

  //กำหนดตัวแปลชื่อ total_score ให้หาผลรวมของคะแนนทั้งหมด
  final total_score = score.reduce((a,b)=> a + b);
  print(total_score);

  //หาค่าเฉลี่ยของคะแนนทั้งหมดและแสดง console
  print((total_score / score.length).toStringAsFixed(2));  
}