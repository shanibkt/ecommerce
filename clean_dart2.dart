import 'dart:io';
import 'dart:math';

void main() {
  Directory dir = Directory('assets/images/home_screen/archive/women fashion');
  File file = File('lib/home_screen/service/local_datas.dart');

  if (!dir.existsSync()) {
    print('Directory not found: ' + dir.path);
    return;
  }

  var entities = dir.listSync(recursive: false);
  List<String> validExtensions = ['.jpg', '.jpeg', '.png', '.webp'];

  Random random = Random();
  StringBuffer buffer = StringBuffer();
  buffer.writeln('class LocalDatas {');
  buffer.writeln('  static List<Map<String, dynamic>> products = [');

  int counter = 1;
  int generatedCount = 0;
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

        String priceStr = price.toStringAsFixed(1);
        String ratingStr = rating.toStringAsFixed(1);

        buffer.writeln('    {');
        buffer.writeln('      "name": "' + displayName + '",');
        buffer.writeln('      "type": "Women Fashion",');
        buffer.writeln('      "price": ' + priceStr + ',');
        buffer.writeln(
          '      "image": "https://picsum.photos/400/600?random=' +
              counter.toString() +
              '&category=fashion",',
        );
        buffer.writeln('      "rating": ' + ratingStr + ',');
        buffer.writeln('    },');
        counter++;
        generatedCount++;
      }
    }
  }

  buffer.writeln('  ];');
  buffer.writeln('}');

  file.writeAsStringSync(buffer.toString());
  print(
    'Generated ' +
        generatedCount.toString() +
        ' products into local_datas.dart',
  );
}
