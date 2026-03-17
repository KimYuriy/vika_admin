import 'dart:math';

class GeneralUtils {
  static int generateID() => Random().nextInt(1000000) ^ Random().nextInt(1000000) + 10000;
}