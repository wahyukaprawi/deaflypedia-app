enum HearingLevel {
  mild('0-25 dB', '0-25 dB (Ringan)'),
  moderate('26-40 dB', '26-40 dB (Sedang)'),
  moderatelySevere('41-55 dB', '41-55 dB (Cukup Berat)'),
  severe('56-70 dB', '56-70 dB (Berat)'),
  verySevere('71-90 dB', '71-90 dB (Sangat Berat)'),
  profound('>90 dB', '>90 dB (Tuli Total)');

  const HearingLevel(this.value, this.label);

  final String value;
  final String label;

  static HearingLevel? fromValue(String? value) {
    for (final level in values) {
      if (level.value == value) return level;
    }
    return null;
  }
}
