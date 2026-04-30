import 'dart:io';
import 'dart:math';

void main() {
  var dir = Directory('assets/images/home_screen/archive/women fashion');
  var file = File('lib/home_screen/service/local_datas.dart');

  var entities = dir.listSync();
  List<String> validExtensions = ['.jpg', '.jpeg', '.png', '.webp'];

  var random = Random();
  var buffer = StringBuffer();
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

        displayName = displayName.replaceAll('"', '');
        displayName = displayName.replaceAll("'", '');

        double price = (random.nextDouble() * 150 + 50);
        double rating = (random.nextDouble() * 1.5 + 3.5);

        buffer.writeln('    {');
        buffer.writeln('      "name": "$displayName",');
        buffer.writeln('      "type": "Women Fashion",');
        buffer.writeln('      "price": ${price.toStringAsFixed(1)},');
        buffer.writeln(
          '      "image": "https://picsum.photos/400/600?random=$counter&category=fashion",',
        );
        buffer.writeln('      "rating": ${rating.toStringAsFixed(1)},');
        buffer.writeln('    },');
        counter++;
      }
    }
  }

  buffer.writeln('  ];');
  buffer.writeln('}');

  file.writeAsStringSync(buffer.toString());
  print('Done!');
}
