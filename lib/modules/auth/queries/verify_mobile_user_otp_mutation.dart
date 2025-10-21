const String verifyMobileUserOtpMutation = r'''
mutation VerifyMobileUserOtp($verifyOtpInput: MobileUserVerifyOtpInput!) {
  verifyMobileUserOtp(verifyOtpInput: $verifyOtpInput) {
    message
    mobileUser {
      active
      email
      emailVerified
      gender
      id
      mobileNumber
      name
    }
    success
    token
  }
}
''';
