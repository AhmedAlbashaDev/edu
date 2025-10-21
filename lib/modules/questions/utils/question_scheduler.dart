import '../models/question_model.dart';

class QuestionScheduler {
  static const int totalGroups = 4;
  static const int questionsPerDay = 5; // Adjust as needed
  
  static Map<String, List<QuestionModel>> scheduleQuestions(List<QuestionModel> questions) {
    final Map<String, List<QuestionModel>> schedule = {};
    
    // Split questions into 4 groups
    final List<List<QuestionModel>> groups = _splitIntoGroups(questions, totalGroups);
    
    // Assign each group to days
    for (int groupIndex = 0; groupIndex < groups.length; groupIndex++) {
      final groupQuestions = groups[groupIndex];
      final groupName = 'Group ${groupIndex + 1}';
      
      // Split group questions into days
      final List<List<QuestionModel>> days = _splitIntoDays(groupQuestions, questionsPerDay);
      
      for (int dayIndex = 0; dayIndex < days.length; dayIndex++) {
        final dayName = 'Day ${dayIndex + 1}';
        final scheduleKey = '$groupName - $dayName';
        schedule[scheduleKey] = days[dayIndex];
      }
    }
    
    return schedule;
  }
  
  static List<List<QuestionModel>> _splitIntoGroups(List<QuestionModel> questions, int groupCount) {
    final List<List<QuestionModel>> groups = List.generate(groupCount, (_) => []);
    
    for (int i = 0; i < questions.length; i++) {
      final groupIndex = i % groupCount;
      groups[groupIndex].add(questions[i]);
    }
    
    return groups;
  }
  
  static List<List<QuestionModel>> _splitIntoDays(List<QuestionModel> questions, int questionsPerDay) {
    final List<List<QuestionModel>> days = [];
    
    for (int i = 0; i < questions.length; i += questionsPerDay) {
      final endIndex = (i + questionsPerDay).clamp(0, questions.length);
      days.add(questions.sublist(i, endIndex));
    }
    
    return days;
  }
  
  // Get total days needed for all groups
  static int getTotalDays(List<QuestionModel> questions) {
    final questionsPerGroup = (questions.length / totalGroups).ceil();
    return (questionsPerGroup / questionsPerDay).ceil() * totalGroups;
  }
  
  // Get questions for a specific group and day
  static List<QuestionModel> getQuestionsForDay(
    List<QuestionModel> questions, 
    int groupNumber, 
    int dayNumber
  ) {
    final groups = _splitIntoGroups(questions, totalGroups);
    
    if (groupNumber < 1 || groupNumber > groups.length) {
      return [];
    }
    
    final groupQuestions = groups[groupNumber - 1];
    final days = _splitIntoDays(groupQuestions, questionsPerDay);
    
    if (dayNumber < 1 || dayNumber > days.length) {
      return [];
    }
    
    return days[dayNumber - 1];
  }
}
