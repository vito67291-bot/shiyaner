import 'dart:math';
import 'dart:convert';

void main() {
  print('=== Dart 库机制示例 ===');
  
  print('');
  print('dart:math 库示例:');
  print('圆周率: ');
  print('随机数: ');
  print('最大值 max(10, 20): ');
  print('最小值 min(10, 20): ');
  
  print('');
  print('dart:convert 库示例:');
  Map<String, dynamic> person = {
    'name': '李四',
    'age': 30,
    'isStudent': false
  };
  String jsonString = jsonEncode(person);
  print('JSON 编码: ');
  
  Map<String, dynamic> decoded = jsonDecode(jsonString);
  print('JSON 解码后姓名: ');
  
  print('');
  print('自定义库示例:');
  Calculator calc = Calculator();
  print('加法 100 + 50 = ');
  print('乘法 10 * 5 = ');
  
  print('');
  print('DateTime 库示例:');
  DateTime now = DateTime.now();
  print('当前时间: ');
  print('年份: ');
  print('月份: ');
  print('日期: ');
}

class Calculator {
  int add(int a, int b) => a + b;
  int subtract(int a, int b) => a - b;
  int multiply(int a, int b) => a * b;
  double divide(int a, int b) => a / b;
}
