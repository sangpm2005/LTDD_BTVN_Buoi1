import 'dart:io';

void main() {
  // a. Nhập vào 1 chuỗi và xuất ra màn hình
  stdout.write('a. Nhập vào một chuỗi: ');
  String? input = stdin.readLineSync();

  // Kiểm tra nếu người dùng không nhập gì hoặc nhập null
  if (input == null || input.isEmpty) {
    print('Bạn chưa nhập chuỗi nào cả.');
    return;
  }

  print('   -> Chuỗi bạn vừa nhập: "$input"');
  print('-' * 30);

  // b. Đếm số ký tự là nguyên âm
  // Nguyên âm cơ bản: u, e, o, a, i (cả hoa và thường)
  String vowels = "ueoaiUEOAI"; 
  int vowelCount = 0;
  
  for (int i = 0; i < input.length; i++) {
    if (vowels.contains(input[i])) {
      vowelCount++;
    }
  }
  print('b. Số ký tự nguyên âm trong chuỗi: $vowelCount');

  // c. Đếm số từ trong chuỗi
  // Logic: Cắt chuỗi bằng khoảng trắng. Cần xử lý trường hợp nhiều khoảng trắng thừa.
  List<String> words = input.trim().split(RegExp(r'\s+'));
  // Nếu chuỗi chỉ toàn khoảng trắng hoặc rỗng sau khi trim thì số từ là 0
  int wordCount = (input.trim().isEmpty) ? 0 : words.length;
  print('c. Số từ có trong chuỗi: $wordCount');

  // d. Kiểm tra chuỗi đối xứng (Palindrome)
  // Logic: Đảo ngược chuỗi và so sánh với chuỗi gốc
  String reversedString = input.split('').reversed.join('');
  // So sánh (có thể chọn so sánh không phân biệt hoa thường bằng cách thêm .toLowerCase())
  bool isSymmetric = input == reversedString;
  
  print('d. Chuỗi có đối xứng không? -> ${isSymmetric ? "Có" : "Không"}');

  // e. Đảo ngược các từ trong chuỗi
  // Ví dụ: "Bò ăn cỏ" -> "cỏ ăn Bò"
  // Ta dùng danh sách 'words' đã tách ở câu c, đảo ngược thứ tự list và nối lại
  String reversedWordsSentence = words.reversed.join(' ');
  print('e. Chuỗi sau khi đảo ngược từ: "$reversedWordsSentence"');
}