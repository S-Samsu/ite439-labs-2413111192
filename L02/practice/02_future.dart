Future<List<String>> fetchNames() async {
  await Future.delayed(const Duration(seconds: 2));
  return ['Mouse', 'Laptop', 'Keyboard'];
}

Future<String> safeFetch({required bool shouldFail}) async {
  try {
    if (shouldFail) {
      throw Exception('Device Error');
    }
    final items = await fetchNames();
    return 'Loading success: (${items.length})';
  } catch (e) {
    return 'Loading fail: $e';
  }
}

void main() async {
  print('Loading...');
  final names = await fetchNames();
  print(names);
  print('Loaded...');

  print(await safeFetch(shouldFail: false));
  print(await safeFetch(shouldFail: true));
}
