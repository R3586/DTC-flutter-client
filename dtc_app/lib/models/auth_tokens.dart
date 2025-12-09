class AuthTokens {
  final String accessToken;
  final String refreshToken;
  AuthTokens({required this.accessToken, required this.refreshToken});
  factory AuthTokens.fromJson(Map<String,dynamic> json){
    return AuthTokens(
      accessToken: json['access_token'] ?? json['tokens']?['access_token'],
      refreshToken: json['refresh_token'] ?? json['tokens']?['refresh_token'],
    );
  }
}
