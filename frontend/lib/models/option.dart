class Option {
  Option({
    required this.id,
    required this.pollId,
    required this.text,
    this.votesCount = 0,
  });

  final int id;
  final int pollId;
  final String text;
  final int votesCount;

  factory Option.fromJson(Map<String, dynamic> json) {
    return Option(
      id: json['id'] as int,
      pollId: json['pollId'] as int,
      text: json['text'] as String,
      votesCount: (json['votesCount'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'pollId': pollId,
        'text': text,
        'votesCount': votesCount,
      };

  Option copyWith({int? id, int? pollId, String? text, int? votesCount}) {
    return Option(
      id: id ?? this.id,
      pollId: pollId ?? this.pollId,
      text: text ?? this.text,
      votesCount: votesCount ?? this.votesCount,
    );
  }
}
