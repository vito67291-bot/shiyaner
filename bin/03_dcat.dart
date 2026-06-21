import 'dart:io';

void main(List<String> arguments) {
  print('=== Dart 命令行工具示例 - dcat ===');
  
  if (arguments.isEmpty) {
    print('使用方法: dart 03_dcat.dart <文件名>');
    print('示例: dart 03_dcat.dart README.md');
    return;
  }
  
  String filename = arguments[0];
  
  try {
    if (File(filename).existsSync()) {
      String content = File(filename).readAsStringSync();
      print('');
      print('文件内容 (\):');
      print('-' * 40);
      print(content);
      print('-' * 40);
      print('文件大小: \ 字符');
    } else {
      print('错误: 文件不存在 - ');
    }
  } catch (e) {
    print('读取文件时发生错误: ');
  }
}
