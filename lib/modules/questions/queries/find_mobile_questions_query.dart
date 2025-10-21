const String findMobileQuestionsQuery = r'''
query findMobileQuestions($args: FindArgs!) {
  findMobileQuestions(args: $args) {
    rows {
      updatedAt
      difficulty
      id
      text
      options
      notes
      category {
        id
        name
      }
      section {
        id
        name
      }
      hint
    }
    count
  }
}
''';
