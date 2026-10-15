import 'package:file_picker/file_picker.dart';

enum AcceptFileType {
  any,
  media,
  image,
  audio,
  video;

  FileType getFilePickerFileType() {
    switch (this) {
      case AcceptFileType.any:
        return FileType.any;
      case AcceptFileType.media:
        return FileType.media;
      case AcceptFileType.image:
        return FileType.image;
      case AcceptFileType.audio:
        return FileType.audio;
      case AcceptFileType.video:
        return FileType.video;
    }
  }
}
