import 'package:flutter/foundation.dart';
import '../core/api/api_client.dart';
import '../models/poll.dart';
import '../services/poll_service.dart';

class PollProvider with ChangeNotifier {
  PollProvider({required ApiClient apiClient})
      : _service = PollService(apiClient);

  final PollService _service;

  List<Poll> _polls = [];
  Poll? _currentPoll;
  bool _loading = false;
  String? _error;

  List<Poll> get polls => List.unmodifiable(_polls);
  Poll? get currentPoll => _currentPoll;
  bool get loading => _loading;
  String? get error => _error;

  void clearError() {
    _error = null;
    notifyListeners();
  }

  Future<void> loadPolls() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _polls = await _service.getAllPolls();
      _error = null;
    } catch (e) {
      _error = e.toString().replaceFirst('ApiException: ', '');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> loadPoll(int id) async {
    _loading = true;
    _error = null;
    _currentPoll = null;
    notifyListeners();
    try {
      _currentPoll = await _service.getPoll(id);
      _error = null;
    } catch (e) {
      _error = e.toString().replaceFirst('ApiException: ', '');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<Poll?> createPoll(String question, List<String> optionTexts, [String? createdBy]) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final poll = await _service.createPoll(question, optionTexts, createdBy);
      await loadPolls();
      _error = null;
      notifyListeners();
      return poll;
    } catch (e) {
      _error = e.toString().replaceFirst('ApiException: ', '');
      notifyListeners();
      return null;
    } finally {
      _loading = false;
    }
  }

  Future<bool> vote(int pollId, int optionId) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _currentPoll = await _service.vote(pollId, optionId);
      await loadPolls();
      _error = null;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceFirst('ApiException: ', '');
      notifyListeners();
      return false;
    } finally {
      _loading = false;
    }
  }

  Future<bool> deletePoll(int id) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      await _service.deletePoll(id);
      _currentPoll = null;
      await loadPolls();
      _error = null;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceFirst('ApiException: ', '');
      notifyListeners();
      return false;
    } finally {
      _loading = false;
    }
  }

  void clearCurrentPoll() {
    _currentPoll = null;
    notifyListeners();
  }
}
