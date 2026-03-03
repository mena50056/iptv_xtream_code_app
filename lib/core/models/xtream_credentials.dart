class XtreamCredentials {
  const XtreamCredentials({
    required this.serverUrl,
    required this.username,
    required this.password,
  });

  final String serverUrl;
  final String username;
  final String password;

  Uri toPlayerApiUri() {
    return Uri.parse('$serverUrl/player_api.php').replace(
      queryParameters: {
        'username': username,
        'password': password,
      },
    );
  }
}
