import 'dart:io';
import 'dart:math';

void main() {
  Directory dir = Directory('assets/images/home_screen/archive/women fashion');
  File file = File('lib/home_screen/service/local_datas.dart');

  var entities = dir.listSync();
  List<String> validExtensions = ['.jpg', '.jpeg', '.png', '.webp'];

  Random random = Random();
  StringBuffer buffer = StringBuffer();
  buffer.writeln('class LocalDatas {');
  buffer.writeln('  static List<Map<String, dynamic>> products = [');

  int counter = 1;
  for (var entity in entities) {
    if (entity is File) {
      String fileName = entity.uri.pathSegments.last;
      bool isValid = validExtensions.any(
        (ext) => fileName.toLowerCase().endsWith(ext),
      );
      if (isValid) {
        String nameWithoutExt = fileName.split('.').first;
        String displayName = nameWithoutExt.length > 25
            ? nameWithoutExt.substring(0, 25) + '...'
            : nameWithoutExt;

        displayName = displayName.replaceAll('\x22', '');
        displayName = displayName.replaceAll('\x27', '');

        double price = (random.nextDouble() * 150 + 50);
        double rating = (random.nextDouble() * 1.5 + 3.5);

        String priceStr = price.toStringAsFixed(1);
        String ratingStr = rating.toStringAsFixed(1);

        buffer.writeln('    {');
        buffer.writeln('      \x22name\x22: \x22' + displayName + '\x22,');
        buffer.writeln('      \x22type\x22: \x22Women Fashion\x22,');
        buffer.writeln('      \x22price\x22: ' + priceStr + ',');
        buffer.writeln(
          '      \x22image\x22: \x22https://picsum.photos/400/600?random=' +
              counter.toString() +
              '&category=fashion\x22,',
        );
        buffer.writeln('      \x22rating\x22: ' + ratingStr + ',');
        buffer.writeln('    },');
        counter++;
      }
    }
  }

  buffer.writeln('  ];');
  buffer.writeln('}');

  file.writeAsStringSync(buffer.toString());
  print('Done perfectly!');
}
