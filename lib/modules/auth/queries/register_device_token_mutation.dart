const String registerDeviceTokenMutation = r'''
mutation RegisterDeviceToken($registerDeviceInput: RegisterDeviceInput!) {
  registerDeviceToken(registerDeviceInput: $registerDeviceInput) {
    active
    createdAt
    id
    platform
    token
    updatedAt
  }
}
''';