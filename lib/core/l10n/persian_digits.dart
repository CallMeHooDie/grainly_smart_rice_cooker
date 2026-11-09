extension PersianDigitsString on String {
  String toPersianDigits() {
    const zero = 0x06F0;
    final buffer = StringBuffer();
    for (final unit in codeUnits) {
      if (unit >= 0x30 && unit <= 0x39) {
        buffer.writeCharCode(zero + (unit - 0x30));
      } else {
        buffer.writeCharCode(unit);
      }
    }
    return buffer.toString();
  }
}

extension PersianDigitsNum on num {
  String toPersianDigits() => toString().toPersianDigits();
}
