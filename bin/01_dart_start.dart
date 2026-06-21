void main() {
  print('=== Dart 基础语法示例 ===');
  
  var name = '张三';
  int age = 25;
  double height = 1.75;
  bool isStudent = true;
  
  print('变量示例:');
  print('姓名: ');
  print('年龄: ');
  print('身高: ');
  print('是否学生: ');
  
  print('');
  print('常量示例:');
  const PI = 3.14159;
  final today = DateTime.now();
  print('PI = ');
  print('今天日期: ');
  
  print('');
  print('条件语句:');
  if (age >= 18) {
    print('\ 是成年人');
  } else {
    print('\ 是未成年人');
  }
  
  print('');
  print('循环语句:');
  for (int i = 1; i <= 5; i++) {
    print('第 \ 次循环');
  }
  
  print('');
  print('函数调用:');
  int result = add(10, 20);
  print('10 + 20 = ');
  
  print('');
  print('列表操作:');
  List<String> fruits = ['苹果', '香蕉', '橙子'];
  fruits.add('葡萄');
  print('水果列表: ');
  
  print('');
  print('映射操作:');
  Map<String, int> scores = {'语文': 90, '数学': 85};
  scores['英语'] = 95;
  print('成绩: ');
}

int add(int a, int b) {
  return a + b;
}
