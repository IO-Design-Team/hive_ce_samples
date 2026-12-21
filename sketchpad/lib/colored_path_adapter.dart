import 'dart:ui';

import 'package:hive_ce/hive_ce.dart';

import 'colored_path.dart';

class ColoredPathAdapter extends TypeAdapter<ColoredPath> {
  @override
  final typeId = 1;

  @override
  ColoredPath read(BinaryReader reader) {
    final colorIndex = reader.readByte();
    final length = reader.readUint32();
    return ColoredPath(colorIndex, [
      for (var i = 0; i < length; i++)
        Offset(reader.readDouble(), reader.readDouble()),
    ]);
  }

  @override
  void write(BinaryWriter writer, ColoredPath path) {
    writer.writeByte(path.colorIndex);
    writer.writeUint32(path.points.length);
    for (final point in path.points) {
      writer.writeDouble(point.dx);
      writer.writeDouble(point.dy);
    }
  }
}
