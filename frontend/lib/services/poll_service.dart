import '../core/api/api_client.dart';
import '../core/api/endpoints.dart';
import '../models/option.dart';
import '../models/poll.dart';

class PollService {
  PollService(this._client);

  final ApiClient _client;

  Future<List<Poll>> getAllPolls() async {
    final res = await _client.get(Endpoints.polls);
    final data = res['data'] as List<dynamic>? ?? res as List<dynamic>? ?? [];
    return data.map((e) => Poll.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Poll> getPoll(int id) async {
    final res = await _client.get(Endpoints.pollById(id));
    return Poll.fromJson(res as Map<String, dynamic>);
  }

  Future<Poll> createPoll(String question, List<String> optionTexts, [String? createdBy]) async {
    final body = <String, dynamic>{
      'question': question,
      'options': optionTexts.map((t) => {'text': t}).toList(),
    };
    if (createdBy != null && createdBy.isNotEmpty) body['createdBy'] = createdBy;
    final res = await _client.post(Endpoints.polls, body);
    return Poll.fromJson(res as Map<String, dynamic>);
  }

  Future<void> deletePoll(int id) async {
    await _client.delete(Endpoints.pollById(id));
  }

  Future<Poll> vote(int pollId, int optionId) async {
    final res = await _client.post(Endpoints.vote(pollId), {'optionId': optionId});
    return Poll.fromJson(res as Map<String, dynamic>);
  }
}
