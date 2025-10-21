const String findMobileCategoriesQuery = r'''
query findMobileCategories($args: FindArgs!) {
  findMobileCategories(args: $args) {
    rows {
      id
      name
      active
      description
      iconUrl
      imageUrls
      updatedAt
      createdAt
      section {
          active
          createdAt
          description
          iconUrl
          id
          imageUrls
          name
          updatedAt
      }
    }
    count
  }
}
''';


