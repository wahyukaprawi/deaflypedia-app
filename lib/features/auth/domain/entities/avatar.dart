import 'package:equatable/equatable.dart';

class Avatar extends Equatable {
  const Avatar({required this.id, required this.url});

  final String id;
  final String url;

  @override
  List<Object?> get props => [id, url];
}
