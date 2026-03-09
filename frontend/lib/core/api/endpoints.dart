class Endpoints {
  static const String polls = '/polls';
  static const String register = '/auth/register';
  static const String login = '/auth/login';

  static String pollById(int id) => '$polls/$id';
  static String vote(int pollId) => '$polls/$pollId/vote';
}
