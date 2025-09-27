void main() {
  List<int> numbers = [4, 1, 2, 1, 2];

  int uniqueNumber = findSingleNumber(numbers);

  print(uniqueNumber);
}

int findSingleNumber(List<int> nums) {
  int result = 0;
  for (var num in nums) {
    result ^= num;
  }
  return result;
}
