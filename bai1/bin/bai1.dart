import 'dart:io';
import 'dart:math';

void main() {
  // --- Yêu cầu: Tạo danh sách số nguyên ngẫu nhiên từ 5 đến 100 ---
  Random rng = Random();
  List<int> list = List.generate(10, (_) => rng.nextInt(96) + 5); // 5 đến 100

  // a. Xuất các phần tử trong danh sách ra màn hình
  print('a. Danh sách ngẫu nhiên vừa tạo:');
  print(list);
  print('-' * 20);

  // b. Tính trung bình cộng các số lẻ
  List<int> odds = list.where((n) => n % 2 != 0).toList();
  if (odds.isEmpty) {
    print('b. Danh sách không có số lẻ.');
  } else {
    double avg = odds.reduce((a, b) => a + b) / odds.length;
    print('b. Trung bình cộng các số lẻ: $avg');
  }

  // c. Kiểm tra danh sách đối xứng
  bool isSymmetric = true;
  for (int i = 0; i < list.length ~/ 2; i++) {
    if (list[i] != list[list.length - 1 - i]) {
      isSymmetric = false;
      break;
    }
  }
  print('c. Danh sách có đối xứng không? -> ${isSymmetric ? "Có" : "Không"}');

  // d. Kiểm tra danh sách có sắp xếp tăng dần không
  bool isSortedAsc = true;
  for (int i = 0; i < list.length - 1; i++) {
    if (list[i] > list[i + 1]) {
      isSortedAsc = false;
      break;
    }
  }
  print('d. Danh sách có tăng dần không? -> ${isSortedAsc ? "Có" : "Không"}');

  // e. Tìm phần tử lớn nhất
  // (Giả sử danh sách không rỗng)
  int maxVal = list.reduce(max);
  print('e. Phần tử lớn nhất trong danh sách: $maxVal');

  // f. Tìm số chẵn lớn nhất
  List<int> evens = list.where((n) => n % 2 == 0).toList();
  if (evens.isEmpty) {
    print('f. Danh sách không có số chẵn.');
  } else {
    int maxEven = evens.reduce(max);
    print('f. Số chẵn lớn nhất là: $maxEven');
  }

  // g. Nhập giá trị, tìm và xóa
  stdout.write('g. Nhập một giá trị số nguyên cần tìm: ');
  String? input = stdin.readLineSync();
  
  if (input != null && int.tryParse(input) != null) {
    int searchVal = int.parse(input);
    
    if (list.contains(searchVal)) {
      print('   -> Tìm thấy số $searchVal. Đang xóa tất cả phần tử này...');
      list.removeWhere((item) => item == searchVal);
      print('   -> Danh sách sau khi xóa: $list');
    } else {
      print('   -> Không tìm thấy.');
    }
  } else {
    print('   -> Giá trị nhập vào không hợp lệ.');
  }
}