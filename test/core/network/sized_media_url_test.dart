import 'package:flutter_test/flutter_test.dart';
import 'package:localgo/core/widgets/app_network_image.dart';

void main() {
  test('asks the API for the smallest copy that covers the widget', () {
    const url = '/api/v1/media/1/file';
    expect(sizedMediaUrl(url, 120), '$url?w=400');
    expect(sizedMediaUrl(url, 400), '$url?w=400');
    expect(sizedMediaUrl(url, 800), '$url?w=1080');
    expect(sizedMediaUrl(url, 1344), url);
    expect(
      sizedMediaUrl('https://cdn.example.com/x', 100),
      'https://cdn.example.com/x',
    );
  });
}
