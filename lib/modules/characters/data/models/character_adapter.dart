import 'package:hive/hive.dart';
import 'character_model.dart';

class CharacterAdapter extends TypeAdapter<CharacterModel> {
  static final _locationAdapter = LocationAdapter();

  @override
  final int typeId = 0;

  @override
  CharacterModel read(BinaryReader reader) {
    return CharacterModel(
      id: reader.readInt(),
      name: reader.readString(),
      status: reader.readString(),
      species: reader.readString(),
      type: reader.readString(),
      gender: reader.readString(),
      origin: _locationAdapter.read(reader),
      location: _locationAdapter.read(reader),
      image: reader.readString(),
      episode: reader.readList().cast<String>(),
      url: reader.readString(),
      created: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, CharacterModel obj) {
    writer.writeInt(obj.id);
    writer.writeString(obj.name);
    writer.writeString(obj.status);
    writer.writeString(obj.species);
    writer.writeString(obj.type);
    writer.writeString(obj.gender);
    _locationAdapter.write(writer, obj.origin);
    _locationAdapter.write(writer, obj.location);
    writer.writeString(obj.image);
    writer.writeList(obj.episode);
    writer.writeString(obj.url);
    writer.writeString(obj.created);
  }
}

class LocationAdapter extends TypeAdapter<LocationModel> {
  @override
  final int typeId = 1;

  @override
  LocationModel read(BinaryReader reader) {
    return LocationModel(
      name: reader.readString(),
      url: reader.readString(),
    );
  }

  @override
  void write(BinaryWriter writer, LocationModel obj) {
    writer.writeString(obj.name);
    writer.writeString(obj.url);
  }
}

