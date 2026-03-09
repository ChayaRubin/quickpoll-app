import 'option.dart';

class Poll {
  Poll({
    required this.id,
    required this.question,
    required this.createdAt,
    this.createdBy,
    this.options = const [],
  });

  final int id;
  final String question;
  final String createdAt;
  final String? createdBy;
  final List<Option> options;

  factory Poll.fromJson(Map<String, dynamic> json) {
    final optionsList = json['options'];
    return Poll(
      id: json['id'] as int,
      question: json['question'] as String,
      createdAt: json['createdAt'] as String,
      createdBy: json['createdBy'] as String?,
      options: optionsList != null
          ? (optionsList as List).map((e) => Option.fromJson(e as Map<String, dynamic>)).toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'question': question,
        'createdAt': createdAt,
        'createdBy': createdBy,
        'options': options.map((e) => e.toJson()).toList(),
      };

  int get totalVotes => options.fold(0, (sum, o) => sum + o.votesCount);
}
