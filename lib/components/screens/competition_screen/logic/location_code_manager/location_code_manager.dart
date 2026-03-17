import 'dart:math';

class LocationCodeManager {
  final Map<String, String> _locationMap = {};
  final Set<String> _usedCodes = {};

  // Полная карта замены кириллических букв на латинские (только заглавные)
  static const Map<String, String> _cyrillicToLatin = {
    'А': 'A', 'В': 'B', 'С': 'C', 'Е': 'E', 'Н': 'H',
    'І': 'I', 'Ј': 'J', 'К': 'K', 'М': 'M', 'О': 'O',
    'Р': 'P', 'Т': 'T', 'Х': 'X', 'Ү': 'Y', 'Ѕ': 'S',
    'Ԛ': 'Q', 'Ꚃ': 'D', 'Ꚁ': 'D', 'Ꙉ': 'L', 'Ꙃ': 'Z',
    'У': 'Y', 'Љ': 'LJ', 'Њ': 'NJ', 'Ћ': 'C', 'Ђ': 'D',
    'Џ': 'DZ', 'Ѣ': 'YE', 'Ѵ': 'Y', 'Ѥ': 'IE',
    // Добавляем дополнительные визуально схожие символы
    'A': 'A', 'B': 'B', 'C': 'C', 'E': 'E', 'H': 'H',
    'I': 'I', 'J': 'J', 'K': 'K', 'M': 'M', 'O': 'O',
    'P': 'P', 'T': 'T', 'X': 'X', 'Y': 'Y', 'S': 'S',
    'Q': 'Q', 'D': 'D', 'L': 'L', 'Z': 'Z',
  };

  String? getOrGenerateCode({required String? location}) {
    if (location == null || location.isEmpty) {
      return null;
    }
    final normalized = _normalizeLocation(location)!;
    
    return _locationMap.putIfAbsent(normalized, () {
      final newCode = _generateUniqueCode();
      _usedCodes.add(newCode);
      return newCode;
    });
  }

  // Новый метод для добавления локации с заданным кодом
  void addLocation({required String? location, required String? code}) {
    final normalized = _normalizeLocation(location);
    if (normalized != null) {
      if (_locationMap.containsKey(normalized)) {
        return;
      }
      if (code != null) {
        _locationMap[normalized] = code;
        _usedCodes.add(code);
      }
    }
  }

  String? _normalizeLocation(String? location) {
    if (location == null) {
      return null;
    }
    return location.toUpperCase().split('').map((char) {
      return _cyrillicToLatin[char] ?? char;
    }).join();
  }

  String _generateUniqueCode() {
    final random = Random();
    String code;
    
    do {
      code = (100000 + random.nextInt(900000)).toString();
    } while (_usedCodes.contains(code));
    
    return code;
  }

  void clear() {
    _locationMap.clear();
    _usedCodes.clear();
  }
}