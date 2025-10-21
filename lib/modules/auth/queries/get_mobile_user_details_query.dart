const String getMobileUserDetailsQuery = r'''
query GetMobileUserDetails {
  getMobileUserDetails {
    active
    email
    emailVerified
    gender
    id
    mobileNumber
    name
  }
}
''';


