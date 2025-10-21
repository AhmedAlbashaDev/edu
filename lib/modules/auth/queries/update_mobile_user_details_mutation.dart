const String updateMobileUserDetailsMutation = r'''
mutation UpdateMobileUserDetails($updateInput: UpdateMobileUserInput!) {
  updateMobileUserDetails(updateInput: $updateInput) {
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
