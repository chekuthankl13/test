class AppConstants {
  AppConstants._();

  static const String appName = 'TaskApp';
  static const String appVersion = '1.0.0';

  // Hive Box Names
  static const String usersBox = 'users_box';
  static const String projectsBox = 'projects_box';
  static const String tasksBox = 'tasks_box';
  static const String commentsBox = 'comments_box';
  static const String sessionBox = 'session_box';

  // Session Keys
  static const String currentUserKey = 'current_user_id';
  static const String isLoggedInKey = 'is_logged_in';

  // Task Statuses
  static const String statusTodo = 'To Do';
  static const String statusInProgress = 'In Progress';
  static const String statusDone = 'Done';

  static const List<String> taskStatuses = [
    statusTodo,
    statusInProgress,
    statusDone,
  ];

  // Priority Levels
  static const String priorityLow = 'Low';
  static const String priorityMedium = 'Medium';
  static const String priorityHigh = 'High';
  static const String priorityUrgent = 'Urgent';

  static const List<String> priorities = [
    priorityLow,
    priorityMedium,
    priorityHigh,
    priorityUrgent,
  ];
}
