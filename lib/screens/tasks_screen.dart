import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TaskItem {
  final String id;
  String title;
  String course;
  String dueTime;
  bool isUrgentTime;
  String priority;
  Color priorityBg;
  Color priorityText;
  bool isCompleted;
  String section; // "today" or "tomorrow"

  TaskItem({
    required this.id,
    required this.title,
    required this.course,
    required this.dueTime,
    this.isUrgentTime = false,
    required this.priority,
    required this.priorityBg,
    required this.priorityText,
    this.isCompleted = false,
    required this.section,
  });
}

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  late List<TaskItem> _tasks;

  @override
  void initState() {
    super.initState();
    _tasks = [
      TaskItem(
        id: "1",
        title: "Lab 6: Navigation and routing",
        course: "CSE 464",
        dueTime: "11:59 PM",
        isUrgentTime: true,
        priority: "High",
        priorityBg: AppColors.priorityHighBg,
        priorityText: AppColors.priorityHighText,
        isCompleted: false,
        section: "today",
      ),
      TaskItem(
        id: "2",
        title: "Read chapter 7: Normalization",
        course: "CSE 303",
        dueTime: "6:00 PM",
        isUrgentTime: false,
        priority: "Medium",
        priorityBg: AppColors.priorityMedBg,
        priorityText: AppColors.priorityMedText,
        isCompleted: false,
        section: "today",
      ),
      TaskItem(
        id: "3",
        title: "Submit quiz 3 reflection",
        course: "MAT 212",
        dueTime: "2:00 PM",
        isUrgentTime: false,
        priority: "Low",
        priorityBg: AppColors.priorityLowBg,
        priorityText: AppColors.priorityLowText,
        isCompleted: true,
        section: "today",
      ),
      TaskItem(
        id: "4",
        title: "ER diagram for library system",
        course: "CSE 303",
        dueTime: "5:00 PM",
        isUrgentTime: false,
        priority: "Medium",
        priorityBg: AppColors.priorityMedBg,
        priorityText: AppColors.priorityMedText,
        isCompleted: false,
        section: "tomorrow",
      ),
      TaskItem(
        id: "5",
        title: "Watch lecture 9",
        course: "CSE 464",
        dueTime: "8:00 PM",
        isUrgentTime: false,
        priority: "Low",
        priorityBg: AppColors.priorityLowBg,
        priorityText: AppColors.priorityLowText,
        isCompleted: false,
        section: "tomorrow",
      ),
    ];
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showAddTaskSheet() {
    final titleController = TextEditingController();
    final courseController = TextEditingController(text: "CSE 464");
    final timeController = TextEditingController(text: "11:59 PM");
    String selectedPriority = "Medium"; // Matches screenshot default
    String selectedSchedule = "today";
    String futureDateLabel = "Future Date";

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
            final isDark = AppColors.isDark(context);

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                left: 20,
                right: 20,
                top: 22,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header: "Add New Task" and Close (X) button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Add New Task",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary(context),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(ctx),
                          icon: Icon(
                            Icons.close_rounded,
                            color: AppColors.textPrimary(context),
                            size: 22,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Task Title field
                    TextField(
                      controller: titleController,
                      style: TextStyle(
                        color: AppColors.textPrimary(context),
                        fontSize: 16,
                      ),
                      decoration: InputDecoration(
                        hintText: "Task Title",
                        hintStyle: TextStyle(
                          color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(
                            color: isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(
                            color: isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Course and Due Time row
                    Row(
                      children: [
                        // Course field
                        Expanded(
                          child: TextField(
                            controller: courseController,
                            style: TextStyle(
                              color: AppColors.textPrimary(context),
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: InputDecoration(
                              labelText: "Course",
                              labelStyle: TextStyle(
                                color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                              floatingLabelBehavior: FloatingLabelBehavior.always,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide(
                                  color: isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: BorderSide(
                                  color: isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 14),

                        // Due Time field
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              final picked = await showTimePicker(
                                context: context,
                                initialTime: const TimeOfDay(hour: 23, minute: 59),
                              );
                              if (picked != null && context.mounted) {
                                timeController.text = picked.format(context);
                                setModalState(() {});
                              }
                            },
                            borderRadius: BorderRadius.circular(14),
                            child: IgnorePointer(
                              child: TextField(
                                controller: timeController,
                                style: TextStyle(
                                  color: AppColors.textPrimary(context),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: InputDecoration(
                                  labelText: "Due Time",
                                  labelStyle: TextStyle(
                                    color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  floatingLabelBehavior: FloatingLabelBehavior.always,
                                  suffixIcon: const Padding(
                                    padding: EdgeInsets.only(right: 12),
                                    child: Icon(
                                      Icons.access_time_rounded,
                                      color: Color(0xFF2563EB),
                                      size: 22,
                                    ),
                                  ),
                                  suffixIconConstraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: BorderSide(
                                      color: isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1),
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: BorderSide(
                                      color: isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // Priority Section
                    Text(
                      "Priority",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 10),

                    Row(
                      children: ["High", "Medium", "Low"].map((priority) {
                        final isSelected = selectedPriority == priority;
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => setModalState(() => selectedPriority = priority),
                              borderRadius: BorderRadius.circular(10),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFF2563EB)
                                      : (isDark ? const Color(0xFF1E293B) : Colors.white),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFF2563EB)
                                        : (isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1)),
                                    width: 1.2,
                                  ),
                                  boxShadow: isSelected
                                      ? const [
                                          BoxShadow(
                                            color: Color(0x332563EB),
                                            blurRadius: 6,
                                            offset: Offset(0, 2),
                                          )
                                        ]
                                      : null,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (isSelected) ...[
                                      const Icon(Icons.check_rounded, color: Colors.white, size: 16),
                                      const SizedBox(width: 6),
                                    ],
                                    Text(
                                      priority,
                                      style: TextStyle(
                                        color: isSelected ? Colors.white : AppColors.textPrimary(context),
                                        fontSize: 14,
                                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 20),

                    // Schedule For Section
                    Text(
                      "Schedule For",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 10),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Row(
                        children: [
                          _buildSchedulePill(
                            label: "Today (Fri, 13 Nov)",
                            value: "today",
                            selectedValue: selectedSchedule,
                            isDark: isDark,
                            context: context,
                            onTap: () => setModalState(() => selectedSchedule = "today"),
                          ),
                          const SizedBox(width: 10),
                          _buildSchedulePill(
                            label: "Tomorrow (Sat, 14 Nov)",
                            value: "tomorrow",
                            selectedValue: selectedSchedule,
                            isDark: isDark,
                            context: context,
                            onTap: () => setModalState(() => selectedSchedule = "tomorrow"),
                          ),
                          const SizedBox(width: 10),
                          _buildSchedulePill(
                            label: futureDateLabel,
                            value: "future",
                            selectedValue: selectedSchedule,
                            isDark: isDark,
                            context: context,
                            onTap: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: DateTime(2026, 11, 15),
                                firstDate: DateTime(2026, 11, 1),
                                lastDate: DateTime(2027, 12, 31),
                              );
                              if (picked != null) {
                                final months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
                                final weekdays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
                                setModalState(() {
                                  selectedSchedule = "future";
                                  futureDateLabel = "${weekdays[picked.weekday - 1]}, ${picked.day} ${months[picked.month - 1]}";
                                });
                              } else {
                                setModalState(() => selectedSchedule = "future");
                              }
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 26),

                    // Save Task Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2563EB),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {
                          if (titleController.text.trim().isEmpty) return;

                          Color pBg = isDark ? AppColors.priorityHighBgDark : AppColors.priorityHighBg;
                          Color pText = isDark ? AppColors.priorityHighTextDark : AppColors.priorityHighText;
                          if (selectedPriority == "Medium") {
                            pBg = isDark ? AppColors.priorityMedBgDark : AppColors.priorityMedBg;
                            pText = isDark ? AppColors.priorityMedTextDark : AppColors.priorityMedText;
                          } else if (selectedPriority == "Low") {
                            pBg = isDark ? AppColors.priorityLowBgDark : AppColors.priorityLowBg;
                            pText = isDark ? AppColors.priorityLowTextDark : AppColors.priorityLowText;
                          }

                          final targetSection = (selectedSchedule == "today") ? "today" : "tomorrow";

                          setState(() {
                            _tasks.insert(
                              0,
                              TaskItem(
                                id: DateTime.now().millisecondsSinceEpoch.toString(),
                                title: titleController.text.trim(),
                                course: courseController.text.trim(),
                                dueTime: timeController.text.trim(),
                                isUrgentTime: selectedPriority == "High",
                                priority: selectedPriority,
                                priorityBg: pBg,
                                priorityText: pText,
                                section: targetSection,
                              ),
                            );
                          });
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Task "${titleController.text.trim()}" saved!'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        child: const Text(
                          "Save Task",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSchedulePill({
    required String label,
    required String value,
    required String selectedValue,
    required bool isDark,
    required BuildContext context,
    required VoidCallback onTap,
  }) {
    final isSelected = selectedValue == value;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF2563EB)
                : (isDark ? const Color(0xFF1E293B) : Colors.white),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFF2563EB)
                  : (isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1)),
              width: 1.2,
            ),
            boxShadow: isSelected
                ? const [
                    BoxShadow(
                      color: Color(0x332563EB),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    )
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isSelected) ...[
                const Icon(Icons.check_rounded, color: Colors.white, size: 16),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textPrimary(context),
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);

    final filteredTasks = _tasks.where((t) {
      if (_searchQuery.isEmpty) return true;
      final q = _searchQuery.toLowerCase();
      return t.title.toLowerCase().contains(q) ||
          t.course.toLowerCase().contains(q);
    }).toList();

    final todayTasks = filteredTasks.where((t) => t.section == "today").toList();
    final tomorrowTasks =
        filteredTasks.where((t) => t.section == "tomorrow").toList();

    return Scaffold(
      backgroundColor: AppColors.background(context),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskSheet,
        backgroundColor: AppColors.primary,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 28,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                "Tasks",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary(context),
                ),
              ),

              const SizedBox(height: 16),

              // Search Bar
              Container(
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.card(context),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border(context)),
                  boxShadow: [
                    BoxShadow(
                      color: isDark ? const Color(0x22000000) : const Color(0x06000000),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  style: TextStyle(color: AppColors.textPrimary(context)),
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Search tasks, courses...",
                    hintStyle: TextStyle(
                      color: AppColors.textMuted(context),
                      fontSize: 14,
                    ),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: AppColors.textMuted(context),
                      size: 22,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Section 1: TODAY · FRI, 13 NOV
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "TODAY · FRI, 13 NOV",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                      color: AppColors.textSecondary(context),
                    ),
                  ),
                  Text(
                    "${todayTasks.length} TASKS",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isDark ? const Color(0xFF60A5FA) : AppColors.primary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              ...todayTasks.map((task) => _buildTaskCard(task)),

              const SizedBox(height: 24),

              // Section 2: TOMORROW · SAT, 14 NOV
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "TOMORROW · SAT, 14 NOV",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                      color: AppColors.textSecondary(context),
                    ),
                  ),
                  Text(
                    "${tomorrowTasks.length} TASKS",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isDark ? const Color(0xFF60A5FA) : AppColors.primary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              ...tomorrowTasks.map((task) => _buildTaskCard(task)),

              const SizedBox(height: 80), // Padding for FAB
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTaskCard(TaskItem task) {
    final isDark = AppColors.isDark(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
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
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Rounded Checkbox
          GestureDetector(
            onTap: () {
              setState(() {
                task.isCompleted = !task.isCompleted;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: task.isCompleted ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(7),
                border: Border.all(
                  color: task.isCompleted
                      ? AppColors.primary
                      : (isDark ? const Color(0xFF475569) : const Color(0xFFCBD5E1)),
                  width: 1.8,
                ),
              ),
              child: task.isCompleted
                  ? const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),

          const SizedBox(width: 14),

          // Title & Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: task.isCompleted
                        ? AppColors.textMuted(context)
                        : AppColors.textPrimary(context),
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 13,
                      color: task.isCompleted
                          ? AppColors.textMuted(context)
                          : AppColors.textSecondary(context),
                    ),
                    children: [
                      TextSpan(text: "${task.course} · "),
                      TextSpan(
                        text: task.dueTime,
                        style: TextStyle(
                          color: task.isCompleted
                              ? AppColors.textMuted(context)
                              : (task.isUrgentTime
                                  ? const Color(0xFFEF4444)
                                  : AppColors.textSecondary(context)),
                          fontWeight: task.isUrgentTime && !task.isCompleted
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // Priority Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isDark
                  ? (task.priority == "High"
                      ? AppColors.priorityHighBgDark
                      : (task.priority == "Medium"
                          ? AppColors.priorityMedBgDark
                          : AppColors.priorityLowBgDark))
                  : task.priorityBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              task.priority,
              style: TextStyle(
                color: isDark
                    ? (task.priority == "High"
                        ? AppColors.priorityHighTextDark
                        : (task.priority == "Medium"
                            ? AppColors.priorityMedTextDark
                            : AppColors.priorityLowTextDark))
                    : task.priorityText,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
