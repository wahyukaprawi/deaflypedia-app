import 'package:equatable/equatable.dart';

class AlphabetSign extends Equatable {
  const AlphabetSign({required this.letter, required this.videoUrl});

  static final List<String> letters = [
    for (var code = 65; code <= 90; code++) String.fromCharCode(code),
  ];

  final String letter;
  final String videoUrl;

  @override
  List<Object?> get props => [letter, videoUrl];
}
