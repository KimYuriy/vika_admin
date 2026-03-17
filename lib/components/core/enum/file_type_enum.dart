enum FileTypeEnum {
  images,
  audios,
  videos,
  files
}

extension FileTypeEnumX on FileTypeEnum {
  String get value {
    switch (this) {
      case FileTypeEnum.images:
        return 'images';
      case FileTypeEnum.audios:
        return 'audios';
      case FileTypeEnum.videos:
        return 'videos';
      default:
        return 'files';
    }
  }
}