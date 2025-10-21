const String signupMutation = r'''
mutation SignupMobileUser($signupInput: MobileUserSignupInput!) {
  signupMobileUser(signupInput: $signupInput) {
    message
    success
  }
}
''';
