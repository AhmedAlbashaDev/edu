import 'package:edu_app/modules/questions/utils/question_scheduler.dart';

import '../models/question_model.dart';

enum GroupStatus { locked, unlocked, completed }
enum DayStatus { locked, unlocked, completed }

class GroupProgress {
  final int groupNumber;
  final GroupStatus status;
  final List<DayProgress> days;
  final bool hasTrophy;

  GroupProgress({
    required this.groupNumber,
    required this.status,
    required this.days,
    this.hasTrophy = false,
  });
}

class DayProgress {
  final int dayNumber;
  final DayStatus status;
  final List<QuestionModel> questions;
  final bool isCompleted;

  DayProgress({
    required this.dayNumber,
    required this.status,
    required this.questions,
    this.isCompleted = false,
  });
}

class QuestionProgressManager {
  static const int totalGroups = 4;
  static const int questionsPerDay = 5;
  
  // Track user progress (you can store this in SharedPreferences or local storage)
  static Map<String, bool> _completedDays = {};
  static Map<String, bool> _completedGroups = {};
  
  // Initialize progress for a user
  static void initializeProgress(String userId) {
    // Load from storage or set defaults
    _completedDays = {};
    _completedGroups = {};
  }
  
  // Mark a day as completed
  static void markDayCompleted(int groupNumber, int dayNumber) {
    final key = 'group_${groupNumber}_day_$dayNumber';
    _completedDays[key] = true;
    
    // Check if group is completed
    if (_isGroupCompleted(groupNumber)) {
      _completedGroups['group_$groupNumber'] = true;
    }
  }
  
  // Check if a day is completed
  static bool isDayCompleted(int groupNumber, int dayNumber) {
    final key = 'group_${groupNumber}_day_$dayNumber';
    return _completedDays[key] ?? false;
  }
  
  // Check if a group is completed
  static bool isGroupCompleted(int groupNumber) {
    return _completedGroups['group_$groupNumber'] ?? false;
  }
  
  // Get group status
  static GroupStatus getGroupStatus(int groupNumber) {
    if (groupNumber == 1) return GroupStatus.unlocked; // First group is always unlocked
    
    // Check if previous group is completed
    if (isGroupCompleted(groupNumber - 1)) {
      return GroupStatus.unlocked;
    }
    
    return GroupStatus.locked;
  }
  
  // Get day status within a group
  static DayStatus getDayStatus(int groupNumber, int dayNumber) {
    final groupStatus = getGroupStatus(groupNumber);
    
    if (groupStatus == GroupStatus.locked) {
      return DayStatus.locked;
    }
    
    if (isDayCompleted(groupNumber, dayNumber)) {
      return DayStatus.completed;
    }
    
    // First day of unlocked group is always available
    if (dayNumber == 1) {
      return DayStatus.unlocked;
    }
    
    // Check if previous day is completed
    if (isDayCompleted(groupNumber, dayNumber - 1)) {
      return DayStatus.unlocked;
    }
    
    return DayStatus.locked;
  }
  
  // Check if group has trophy (completed)
  static bool groupHasTrophy(int groupNumber) {
    return isGroupCompleted(groupNumber);
  }
  
  // Get all groups with their progress
  static List<GroupProgress> getAllGroupsProgress(List<QuestionModel> questions) {
    final List<GroupProgress> groups = [];
    
    // Split questions into groups
    final List<List<QuestionModel>> questionGroups = _splitIntoGroups(questions, totalGroups);
    
    for (int i = 0; i < questionGroups.length; i++) {
      final groupNumber = i + 1;
      final groupQuestions = questionGroups[i];
      final groupStatus = getGroupStatus(groupNumber);
      
      // Split group questions into days
      final List<List<QuestionModel>> questionDays = _splitIntoDays(groupQuestions, questionsPerDay);
      
      final List<DayProgress> days = [];
      for (int j = 0; j < questionDays.length; j++) {
        final dayNumber = j + 1;
        final dayQuestions = questionDays[j];
        final dayStatus = getDayStatus(groupNumber, dayNumber);
        final isCompleted = isDayCompleted(groupNumber, dayNumber);
        
        days.add(DayProgress(
          dayNumber: dayNumber,
          status: dayStatus,
          questions: dayQuestions,
          isCompleted: isCompleted,
        ));
      }
      
      groups.add(GroupProgress(
        groupNumber: groupNumber,
        status: groupStatus,
        days: days,
        hasTrophy: groupHasTrophy(groupNumber),
      ));
    }
    
    return groups;
  }
  
  // Get questions for a specific day (if unlocked)
  static List<QuestionModel> getQuestionsForDay(
    List<QuestionModel> questions,
    int groupNumber,
    int dayNumber,
  ) {
    final dayStatus = getDayStatus(groupNumber, dayNumber);
    
    if (dayStatus == DayStatus.locked) {
      return [];
    }
    
    return QuestionScheduler.getQuestionsForDay(questions, groupNumber, dayNumber);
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
  
  static bool _isGroupCompleted(int groupNumber) {
    // Check if all days in the group are completed
    for (int day = 1; day <= 7; day++) { // Assuming 7 days per group
      if (!isDayCompleted(groupNumber, day)) {
        return false;
      }
    }
    return true;
  }
}
