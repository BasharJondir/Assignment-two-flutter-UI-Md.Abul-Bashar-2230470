import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DueTask {
  final Color accentColor;
  final String title;
  final String subtitle;
  final String priorityLabel;
  final bool isHighPriority;
  final bool isMedPriority;

  const DueTask({
    required this.accentColor,
    required this.title,
    required this.subtitle,
    required this.priorityLabel,
    this.isHighPriority = false,
    this.isMedPriority = false,
  });
}

class ClassScheduleItem {
  final String time;
  final String course;
  final String room;
  final Color timeColor;
  final Color lightBg;
  final Color lightBorder;

  const ClassScheduleItem({
    required this.time,
    required this.course,
    required this.room,
    required this.timeColor,
    required this.lightBg,
    required this.lightBorder,
  });
}

class DaySchedule {
  final String day;
  final String date;
  final String fullName;
  final bool isToday;
  final String studyTime;
  final String goalTime;
  final double progress;
  final String tasksSummary;
  final List<DueTask> dueTasks;
  final List<ClassScheduleItem> classes;

  const DaySchedule({
    required this.day,
    required this.date,
    required this.fullName,
    this.isToday = false,
    required this.studyTime,
    required this.goalTime,
    required this.progress,
    required this.tasksSummary,
    required this.dueTasks,
    required this.classes,
  });
}

class NotificationItem {
  final String id;
  final String title;
  final String time;
  final String course;
  final IconData icon;
  final Color iconColor;
  bool isUnread;

  NotificationItem({
    required this.id,
    required this.title,
    required this.time,
    required this.course,
    required this.icon,
    required this.iconColor,
    this.isUnread = true,
  });
}

class HomeScreen extends StatefulWidget {
  final VoidCallback? onNavigateToTasks;

  const HomeScreen({super.key, this.onNavigateToTasks});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedDayIndex = 4; // Friday 13 (index 4 in Mon..Sun)

  static const List<DaySchedule> _days = [
    DaySchedule(
      day: "Mon",
      date: "9",
      fullName: "Monday",
      studyTime: "1h 45m",
      goalTime: " of 3h",
      progress: 0.58,
      tasksSummary: "2 tasks due · 3 day streak",
      dueTasks: [
        DueTask(
          accentColor: Color(0xFFF59E0B),
          title: "Lab 5: State management reflection",
          subtitle: "CSE 464 · Mon, 11:59 PM",
          priorityLabel: "Medium",
          isMedPriority: true,
        ),
        DueTask(
          accentColor: Color(0xFF10B981),
          title: "Reading: Relational Algebra",
          subtitle: "CSE 303 · Mon, 6:00 PM",
          priorityLabel: "Low",
        ),
      ],
      classes: [
        ClassScheduleItem(
          time: "10:00 AM",
          course: "CSE 464",
          room: "Room 7012",
          timeColor: AppColors.primary,
          lightBg: Color(0xFFF0F5FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
        ClassScheduleItem(
          time: "1:30 PM",
          course: "CSE 303",
          room: "Room 5014",
          timeColor: Color(0xFFF59E0B),
          lightBg: Color(0xFFFFFBEB),
          lightBorder: Color(0xFFFEF3C7),
        ),
      ],
    ),
    DaySchedule(
      day: "Tue",
      date: "10",
      fullName: "Tuesday",
      studyTime: "2h 30m",
      goalTime: " of 3h",
      progress: 0.83,
      tasksSummary: "1 task due · 4 day streak",
      dueTasks: [
        DueTask(
          accentColor: Color(0xFFEF4444),
          title: "Quiz 3: Vector Spaces practice",
          subtitle: "MAT 212 · Tue, 2:00 PM",
          priorityLabel: "High",
          isHighPriority: true,
        ),
      ],
      classes: [
        ClassScheduleItem(
          time: "11:30 AM",
          course: "MAT 212",
          room: "Room 3021",
          timeColor: Color(0xFF22C55E),
          lightBg: Color(0xFFF0FDF4),
          lightBorder: Color(0xFFDCFCE7),
        ),
        ClassScheduleItem(
          time: "3:30 PM",
          course: "CSE 464 Lab",
          room: "Lab 4",
          timeColor: AppColors.primary,
          lightBg: Color(0xFFF0F5FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
      ],
    ),
    DaySchedule(
      day: "Wed",
      date: "11",
      fullName: "Wednesday",
      studyTime: "3h 00m",
      goalTime: " of 3h",
      progress: 1.0,
      tasksSummary: "Goal accomplished! · 5 day streak",
      dueTasks: [
        DueTask(
          accentColor: Color(0xFFEF4444),
          title: "SQL Assignment 2 queries",
          subtitle: "CSE 303 · Wed, 8:00 PM",
          priorityLabel: "High",
          isHighPriority: true,
        ),
      ],
      classes: [
        ClassScheduleItem(
          time: "10:00 AM",
          course: "CSE 303",
          room: "Room 5014",
          timeColor: Color(0xFFF59E0B),
          lightBg: Color(0xFFFFFBEB),
          lightBorder: Color(0xFFFEF3C7),
        ),
        ClassScheduleItem(
          time: "1:30 PM",
          course: "MAT 212",
          room: "Room 3021",
          timeColor: Color(0xFF22C55E),
          lightBg: Color(0xFFF0FDF4),
          lightBorder: Color(0xFFDCFCE7),
        ),
      ],
    ),
    DaySchedule(
      day: "Thu",
      date: "12",
      fullName: "Thursday",
      studyTime: "2h 00m",
      goalTime: " of 3h",
      progress: 0.67,
      tasksSummary: "2 tasks due · 5 day streak",
      dueTasks: [
        DueTask(
          accentColor: Color(0xFFEF4444),
          title: "Flutter Widget Tree diagram",
          subtitle: "CSE 464 · Thu, 11:59 PM",
          priorityLabel: "High",
          isHighPriority: true,
        ),
        DueTask(
          accentColor: Color(0xFFF59E0B),
          title: "Matrix transformations sheet",
          subtitle: "MAT 212 · Thu, 4:00 PM",
          priorityLabel: "Medium",
          isMedPriority: true,
        ),
      ],
      classes: [
        ClassScheduleItem(
          time: "10:00 AM",
          course: "CSE 464",
          room: "Room 7012",
          timeColor: AppColors.primary,
          lightBg: Color(0xFFF0F5FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
        ClassScheduleItem(
          time: "2:00 PM",
          course: "CSE 303 Lab",
          room: "Lab 2",
          timeColor: Color(0xFFF59E0B),
          lightBg: Color(0xFFFFFBEB),
          lightBorder: Color(0xFFFEF3C7),
        ),
      ],
    ),
    DaySchedule(
      day: "Fri",
      date: "13",
      fullName: "Friday",
      isToday: true,
      studyTime: "2h 15m",
      goalTime: " of 3h",
      progress: 0.75,
      tasksSummary: "3 tasks due today · 6 day streak",
      dueTasks: [
        DueTask(
          accentColor: Color(0xFFEF4444),
          title: "Lab 6: Navigation and routing",
          subtitle: "CSE 464 · Today, 11:59 PM",
          priorityLabel: "High",
          isHighPriority: true,
        ),
        DueTask(
          accentColor: Color(0xFFF59E0B),
          title: "ER diagram for library system",
          subtitle: "CSE 303 · Tomorrow, 5:00 PM",
          priorityLabel: "Medium",
          isMedPriority: true,
        ),
      ],
      classes: [
        ClassScheduleItem(
          time: "10:00 AM",
          course: "CSE 464",
          room: "Room 7012",
          timeColor: AppColors.primary,
          lightBg: Color(0xFFF0F5FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
        ClassScheduleItem(
          time: "1:30 PM",
          course: "MAT 212",
          room: "Room 3021",
          timeColor: Color(0xFF22C55E),
          lightBg: Color(0xFFF0FDF4),
          lightBorder: Color(0xFFDCFCE7),
        ),
        ClassScheduleItem(
          time: "4:00 PM",
          course: "CSE 303",
          room: "Room 5014",
          timeColor: Color(0xFFF59E0B),
          lightBg: Color(0xFFFFFBEB),
          lightBorder: Color(0xFFFEF3C7),
        ),
      ],
    ),
    DaySchedule(
      day: "Sat",
      date: "14",
      fullName: "Saturday",
      studyTime: "1h 10m",
      goalTime: " of 2h",
      progress: 0.58,
      tasksSummary: "1 task due · 7 day streak",
      dueTasks: [
        DueTask(
          accentColor: Color(0xFFF59E0B),
          title: "ER diagram for library system",
          subtitle: "CSE 303 · Today, 5:00 PM",
          priorityLabel: "Medium",
          isMedPriority: true,
        ),
      ],
      classes: [
        ClassScheduleItem(
          time: "11:00 AM",
          course: "Open Coding Lab",
          room: "Library",
          timeColor: AppColors.primary,
          lightBg: Color(0xFFF0F5FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
        ClassScheduleItem(
          time: "3:00 PM",
          course: "Project Discussion",
          room: "Online Room 2",
          timeColor: Color(0xFF22C55E),
          lightBg: Color(0xFFF0FDF4),
          lightBorder: Color(0xFFDCFCE7),
        ),
      ],
    ),
    DaySchedule(
      day: "Sun",
      date: "15",
      fullName: "Sunday",
      studyTime: "0h 45m",
      goalTime: " of 2h",
      progress: 0.38,
      tasksSummary: "Prep for next week · 8 day streak",
      dueTasks: [
        DueTask(
          accentColor: Color(0xFF10B981),
          title: "Weekly reflection and planner",
          subtitle: "General · Sun, 9:00 PM",
          priorityLabel: "Low",
        ),
      ],
      classes: [
        ClassScheduleItem(
          time: "4:00 PM",
          course: "Weekly Review & QA",
          room: "Room 1010",
          timeColor: AppColors.primary,
          lightBg: Color(0xFFF0F5FF),
          lightBorder: Color(0xFFDBEAFE),
        ),
      ],
    ),
  ];

  bool _hasUnreadNotifications = true;

  late final List<NotificationItem> _notifications = [
    NotificationItem(
      id: "1",
      title: "Lab 6: Navigation and routing is due today at 11:59 PM",
      time: "10 mins ago",
      course: "CSE 464",
      icon: Icons.assignment_late_rounded,
      iconColor: const Color(0xFFEF4444),
      isUnread: true,
    ),
    NotificationItem(
      id: "2",
      title: "Class starting soon: CSE 464 in Room 7012",
      time: "45 mins ago",
      course: "Room 7012",
      icon: Icons.schedule_rounded,
      iconColor: const Color(0xFF2563EB),
      isUnread: true,
    ),
    NotificationItem(
      id: "3",
      title: "Daily Study Goal: 45m left to reach your 3h target!",
      time: "2 hours ago",
      course: "Goal Tracker",
      icon: Icons.track_changes_rounded,
      iconColor: const Color(0xFFF59E0B),
      isUnread: true,
    ),
    NotificationItem(
      id: "4",
      title: "Quiz 3 grade posted: 18/20",
      time: "Yesterday",
      course: "MAT 212",
      icon: Icons.check_circle_rounded,
      iconColor: const Color(0xFF22C55E),
      isUnread: false,
    ),
  ];

  void _showNotificationsModal(BuildContext context) {
    final isDark = AppColors.isDark(context);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.card(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final unreadCount = _notifications.where((n) => n.isUnread).length;

            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Handle Bar
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: AppColors.border(context),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),

                    // Header Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Notifications",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary(context),
                              ),
                            ),
                            if (unreadCount > 0) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEF4444),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  "$unreadCount",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        if (unreadCount > 0)
                          TextButton(
                            onPressed: () {
                              setState(() {
                                for (var n in _notifications) {
                                  n.isUnread = false;
                                }
                                _hasUnreadNotifications = false;
                              });
                              setModalState(() {});
                            },
                            child: Text(
                              "Mark all as read",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isDark ? const Color(0xFF60A5FA) : AppColors.primary,
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Notifications List
                    ..._notifications.map((item) {
                      return InkWell(
                        onTap: () {
                          setState(() {
                            item.isUnread = false;
                            _hasUnreadNotifications = _notifications.any((n) => n.isUnread);
                          });
                          setModalState(() {});
                        },
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: item.isUnread
                                ? (isDark ? const Color(0xFF1E293B) : const Color(0xFFF0F5FF))
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: item.isUnread
                                  ? (isDark ? const Color(0xFF2563EB).withValues(alpha: 0.4) : const Color(0xFFDBEAFE))
                                  : AppColors.border(context),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: item.iconColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Icon(
                                    item.icon,
                                    color: item.iconColor,
                                    size: 20,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            item.course,
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.textPrimary(context),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          item.time,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: AppColors.textSecondary(context),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      item.title,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: item.isUnread ? FontWeight.bold : FontWeight.normal,
                                        color: AppColors.textPrimary(context),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (item.isUnread) ...[
                                const SizedBox(width: 8),
                                Container(
                                  width: 8,
                                  height: 8,
                                  margin: const EdgeInsets.only(top: 6),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF2563EB),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 8),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final selectedDay = _days[_selectedDayIndex];

    final goalCardTitle = selectedDay.isToday
        ? "TODAY'S STUDY GOAL"
        : "${selectedDay.fullName.toUpperCase()}'S STUDY GOAL";

    final classesSectionTitle =
        selectedDay.isToday ? "Today's classes" : "${selectedDay.fullName}'s classes";

    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                children: [
                  const CircleAvatar(
                    radius: 23,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      "AB",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Good morning,",
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary(context),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "Md.Abul Bashar",
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColors.textPrimary(context),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => _showNotificationsModal(context),
                      child: Tooltip(
                        message: "Notifications",
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.card(context),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.border(context)),
                            boxShadow: [
                              BoxShadow(
                                color: isDark ? const Color(0x22000000) : const Color(0x08000000),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Icon(
                                  Icons.notifications_none_rounded,
                                  size: 22,
                                  color: AppColors.textPrimary(context),
                                ),
                              ),
                              if (_hasUnreadNotifications)
                                Positioned(
                                  top: 11,
                                  right: 12,
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFEF4444),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // Calendar Strip (Responsive)
              Row(
                children: List.generate(_days.length, (index) {
                  final isSelected = index == _selectedDayIndex;
                  final item = _days[index];
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: index < _days.length - 1 ? 6 : 0,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedDayIndex = index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : AppColors.card(context),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected ? AppColors.primary : AppColors.border(context),
                            ),
                            boxShadow: isSelected
                                ? const [
                                    BoxShadow(
                                      color: Color(0x552563EB),
                                      blurRadius: 8,
                                      offset: Offset(0, 4),
                                    ),
                                  ]
                                : [
                                    BoxShadow(
                                      color: isDark ? const Color(0x22000000) : const Color(0x06000000),
                                      blurRadius: 2,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                item.day,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: isSelected
                                      ? const Color(0xD9FFFFFF)
                                      : AppColors.textMuted(context),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.date,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected
                                      ? Colors.white
                                      : AppColors.textPrimary(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 22),

              // Study Goal Card (Changes based on selected date)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x4D2563EB),
                      blurRadius: 14,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goalCardTitle,
                      style: const TextStyle(
                        color: Color(0xD2FFFFFF),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          selectedDay.studyTime,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: -0.5,
                          ),
                        ),
                        Text(
                          selectedDay.goalTime,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xD8FFFFFF),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    // Progress Track
                    LayoutBuilder(
                      builder: (context, constraints) {
                        return Stack(
                          children: [
                            Container(
                              height: 8,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: const Color(0x40FFFFFF),
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              height: 8,
                              width: constraints.maxWidth * selectedDay.progress,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const Icon(
                          Icons.check_circle_outline_rounded,
                          size: 16,
                          color: Color(0xE5FFFFFF),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            selectedDay.tasksSummary,
                            style: const TextStyle(
                              color: Color(0xEBFFFFFF),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Due soon Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Due soon",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                  InkWell(
                    onTap: widget.onNavigateToTasks,
                    child: Text(
                      "See all",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isDark ? const Color(0xFF60A5FA) : AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Due soon cards
              ...selectedDay.dueTasks.map((task) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _buildDueCard(
                    context: context,
                    accentColor: task.accentColor,
                    title: task.title,
                    subtitle: task.subtitle,
                    priorityLabel: task.priorityLabel,
                    priorityBg: task.isHighPriority
                        ? (isDark ? AppColors.priorityHighBgDark : AppColors.priorityHighBg)
                        : (task.isMedPriority
                            ? (isDark ? AppColors.priorityMedBgDark : AppColors.priorityMedBg)
                            : (isDark ? AppColors.priorityLowBgDark : AppColors.priorityLowBg)),
                    priorityText: task.isHighPriority
                        ? (isDark ? AppColors.priorityHighTextDark : AppColors.priorityHighText)
                        : (task.isMedPriority
                            ? (isDark ? AppColors.priorityMedTextDark : AppColors.priorityMedText)
                            : (isDark ? AppColors.priorityLowTextDark : AppColors.priorityLowText)),
                  ),
                );
              }),

              const SizedBox(height: 14),

              // Classes Section (Dynamic header based on selected date)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    classesSectionTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                  Text(
                    "Timetable",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark ? const Color(0xFF60A5FA) : AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: selectedDay.classes.map((cls) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: _buildClassCard(
                        context: context,
                        time: cls.time,
                        timeColor: isDark ? const Color(0xFF60A5FA) : cls.timeColor,
                        course: cls.course,
                        room: cls.room,
                        bgColor: isDark ? const Color(0xFF1E293B) : cls.lightBg,
                        borderColor: isDark ? const Color(0xFF2563EB) : cls.lightBorder,
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDueCard({
    required BuildContext context,
    required Color accentColor,
    required String title,
    required String subtitle,
    required String priorityLabel,
    required Color priorityBg,
    required Color priorityText,
  }) {
    final isDark = AppColors.isDark(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border(context)),
        boxShadow: [
          BoxShadow(
            color: isDark ? const Color(0x22000000) : const Color(0x06000000),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 40,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary(context),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: priorityBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              priorityLabel,
              style: TextStyle(
                color: priorityText,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClassCard({
    required BuildContext context,
    required String time,
    required Color timeColor,
    required String course,
    required String room,
    required Color bgColor,
    required Color borderColor,
  }) {
    return Container(
      width: 165,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            time,
            style: TextStyle(
              color: timeColor,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            course,
            style: TextStyle(
              color: AppColors.textPrimary(context),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            room,
            style: TextStyle(
              color: AppColors.textSecondary(context),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
