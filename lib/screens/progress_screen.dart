import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class WeekData {
  final String label;
  final String studied;
  final String tasksDone;
  final String streak;
  final String goalText;
  final String goalPercent;
  final double goalProgress;
  final String vsLastWeek;
  final bool vsLastWeekPositive;

  const WeekData({
    required this.label,
    required this.studied,
    required this.tasksDone,
    required this.streak,
    required this.goalText,
    required this.goalPercent,
    required this.goalProgress,
    required this.vsLastWeek,
    this.vsLastWeekPositive = true,
  });
}

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  int _currentWeekIndex = 1; // Starts at "This week · 9 to 15 Nov"

  static const List<WeekData> _weeks = [
    WeekData(
      label: "Past week · 2 to 8 Nov",
      studied: "8h 10m",
      tasksDone: "11",
      streak: "5 days",
      goalText: "8h 10m of 12h goal",
      goalPercent: "68%",
      goalProgress: 0.68,
      vsLastWeek: "+8% vs prev week",
      vsLastWeekPositive: true,
    ),
    WeekData(
      label: "This week · 9 to 15 Nov",
      studied: "9h 21m",
      tasksDone: "14",
      streak: "6 days",
      goalText: "9h 21m of 12h goal",
      goalPercent: "78%",
      goalProgress: 0.78,
      vsLastWeek: "+18% vs last week",
      vsLastWeekPositive: true,
    ),
    WeekData(
      label: "Next week · 16 to 22 Nov",
      studied: "11h 05m",
      tasksDone: "16",
      streak: "7 days",
      goalText: "11h 05m of 12h goal",
      goalPercent: "92%",
      goalProgress: 0.92,
      vsLastWeek: "+14% vs prev week",
      vsLastWeekPositive: true,
    ),
    WeekData(
      label: "Upcoming · 23 to 29 Nov",
      studied: "5h 40m",
      tasksDone: "6",
      streak: "3 days",
      goalText: "5h 40m of 12h goal",
      goalPercent: "47%",
      goalProgress: 0.47,
      vsLastWeek: "-10% vs prev week",
      vsLastWeekPositive: false,
    ),
  ];

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 11, 13),
      firstDate: DateTime(2025, 1, 1),
      lastDate: DateTime(2027, 12, 31),
      helpText: "SELECT PROGRESS DATE",
    );

    if (picked != null && mounted) {
      if (picked.day <= 8) {
        setState(() => _currentWeekIndex = 0);
      } else if (picked.day <= 15) {
        setState(() => _currentWeekIndex = 1);
      } else if (picked.day <= 22) {
        setState(() => _currentWeekIndex = 2);
      } else {
        setState(() => _currentWeekIndex = 3);
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Showing progress for: ${_weeks[_currentWeekIndex].label}",
          ),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _showWeekSelectionModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.card(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8, bottom: 12),
                  child: Text(
                    "Select Week",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                ),
                ...List.generate(_weeks.length, (index) {
                  final isSelected = index == _currentWeekIndex;
                  return ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    tileColor: isSelected
                        ? AppColors.primary.withValues(alpha: 0.1)
                        : null,
                    leading: Icon(
                      isSelected
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textSecondary(context),
                    ),
                    title: Text(
                      _weeks[index].label,
                      style: TextStyle(
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textPrimary(context),
                      ),
                    ),
                    subtitle: Text(
                      "${_weeks[index].studied} · ${_weeks[index].tasksDone} tasks done",
                      style: TextStyle(
                        color: AppColors.textSecondary(context),
                        fontSize: 12,
                      ),
                    ),
                    onTap: () {
                      setState(() => _currentWeekIndex = index);
                      Navigator.pop(ctx);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final currentWeek = _weeks[_currentWeekIndex];

    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Progress",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _pickDate,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.card(context),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border(context)),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.calendar_today_outlined,
                            size: 20,
                            color: AppColors.textSecondary(context),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Week Selector Bar
              Container(
                decoration: BoxDecoration(
                  color: AppColors.card(context),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border(context)),
                  boxShadow: [
                    BoxShadow(
                      color: isDark
                          ? const Color(0x22000000)
                          : const Color(0x06000000),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Previous Week Chevron
                    IconButton(
                      icon: Icon(
                        Icons.chevron_left_rounded,
                        color: _currentWeekIndex > 0
                            ? AppColors.textPrimary(context)
                            : AppColors.textSecondary(context).withValues(alpha: 0.3),
                        size: 24,
                      ),
                      tooltip: "Previous week",
                      onPressed: _currentWeekIndex > 0
                          ? () => setState(() => _currentWeekIndex--)
                          : null,
                    ),

                    // Center Week Label (Clickable for picker sheet)
                    Expanded(
                      child: InkWell(
                        onTap: () => _showWeekSelectionModal(context),
                        borderRadius: BorderRadius.circular(8),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  currentWeek.label,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary(context),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_drop_down_rounded,
                                  size: 18,
                                  color: AppColors.textSecondary(context),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Next Week Chevron
                    IconButton(
                      icon: Icon(
                        Icons.chevron_right_rounded,
                        color: _currentWeekIndex < _weeks.length - 1
                            ? AppColors.textPrimary(context)
                            : AppColors.textSecondary(context).withValues(alpha: 0.3),
                        size: 24,
                      ),
                      tooltip: "Next week",
                      onPressed: _currentWeekIndex < _weeks.length - 1
                          ? () => setState(() => _currentWeekIndex++)
                          : null,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // 3 Summary Stat Cards
              Row(
                children: [
                  Expanded(
                    child: _buildSummaryCard(
                      context: context,
                      icon: Icons.access_time_rounded,
                      iconBg: isDark
                          ? const Color(0xFF1E3A8A).withValues(alpha: 0.5)
                          : const Color(0xFFEFF6FF),
                      iconColor:
                          isDark ? const Color(0xFF60A5FA) : AppColors.primary,
                      stat: currentWeek.studied,
                      label: "Studied",
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildSummaryCard(
                      context: context,
                      icon: Icons.check_circle_outline_rounded,
                      iconBg: isDark
                          ? const Color(0xFF064E3B).withValues(alpha: 0.5)
                          : const Color(0xFFF0FDF4),
                      iconColor: const Color(0xFF22C55E),
                      stat: currentWeek.tasksDone,
                      label: "Tasks done",
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildSummaryCard(
                      context: context,
                      icon: Icons.local_fire_department_rounded,
                      iconBg: isDark
                          ? const Color(0xFF7C2D12).withValues(alpha: 0.5)
                          : const Color(0xFFFFF7ED),
                      iconColor: const Color(0xFFEA580C),
                      stat: currentWeek.streak,
                      label: "Streak",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Weekly Goal Card ("This week")
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.card(context),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border(context)),
                  boxShadow: [
                    BoxShadow(
                      color: isDark
                          ? const Color(0x22000000)
                          : const Color(0x06000000),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          currentWeek.label.split(" · ")[0],
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary(context),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          currentWeek.goalPercent,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isDark
                                ? const Color(0xFF60A5FA)
                                : AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      currentWeek.goalText,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary(context),
                      ),
                    ),
                    const SizedBox(height: 14),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: currentWeek.goalProgress,
                        minHeight: 8,
                        backgroundColor: isDark
                            ? const Color(0xFF334155)
                            : const Color(0xFFE2E8F0),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          isDark
                              ? const Color(0xFF60A5FA)
                              : AppColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: currentWeek.vsLastWeekPositive
                                ? (isDark
                                    ? const Color(0xFF064E3B).withValues(alpha: 0.5)
                                    : const Color(0xFFDCFCE7))
                                : (isDark
                                    ? const Color(0xFF7F1D1D).withValues(alpha: 0.5)
                                    : const Color(0xFFFEE2E2)),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                currentWeek.vsLastWeekPositive
                                    ? Icons.trending_up_rounded
                                    : Icons.trending_down_rounded,
                                size: 14,
                                color: currentWeek.vsLastWeekPositive
                                    ? const Color(0xFF16A34A)
                                    : const Color(0xFFDC2626),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                currentWeek.vsLastWeek,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: currentWeek.vsLastWeekPositive
                                      ? const Color(0xFF16A34A)
                                      : const Color(0xFFDC2626),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Courses Section Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Courses",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary(context),
                    ),
                  ),
                  Text(
                    "Manage",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? const Color(0xFF60A5FA)
                          : AppColors.primary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Course Card 1: CSE 464 · Mobile Dev
              _buildCourseProgressCard(
                context: context,
                codeBadge: "464",
                badgeBg: isDark
                    ? const Color(0xFF1E3A8A).withValues(alpha: 0.5)
                    : const Color(0xFFEFF6FF),
                badgeText: isDark ? const Color(0xFF60A5FA) : AppColors.primary,
                title: "CSE 464 · Mobile Dev",
                percentage: "72%",
                progressColor:
                    isDark ? const Color(0xFF60A5FA) : AppColors.primary,
                progressValue: 0.72,
                subtitle: "Next: Lab 6, today",
              ),

              const SizedBox(height: 12),

              // Course Card 2: CSE 303 · Databases
              _buildCourseProgressCard(
                context: context,
                codeBadge: "303",
                badgeBg: isDark
                    ? const Color(0xFF78350F).withValues(alpha: 0.5)
                    : const Color(0xFFFEF3C7),
                badgeText: const Color(0xFFD97706),
                title: "CSE 303 · Databases",
                percentage: "58%",
                progressColor: const Color(0xFFF59E0B),
                progressValue: 0.58,
                subtitle: "Next: Quiz 4, Thu",
              ),

              const SizedBox(height: 12),

              // Course Card 3: MAT 212 · Linear Algebra
              _buildCourseProgressCard(
                context: context,
                codeBadge: "212",
                badgeBg: isDark
                    ? const Color(0xFF064E3B).withValues(alpha: 0.5)
                    : const Color(0xFFF0FDF4),
                badgeText: const Color(0xFF16A34A),
                title: "MAT 212 · Linear Algebra",
                percentage: "84%",
                progressColor: const Color(0xFF22C55E),
                progressValue: 0.84,
                subtitle: "Next: Assignment 3, Fri",
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard({
    required BuildContext context,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String stat,
    required String label,
  }) {
    final isDark = AppColors.isDark(context);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border(context)),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? const Color(0x22000000)
                : const Color(0x06000000),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: iconBg,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                icon,
                color: iconColor,
                size: 20,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            stat,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary(context),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary(context),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseProgressCard({
    required BuildContext context,
    required String codeBadge,
    required Color badgeBg,
    required Color badgeText,
    required String title,
    required String percentage,
    required Color progressColor,
    required double progressValue,
    required String subtitle,
  }) {
    final isDark = AppColors.isDark(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border(context)),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? const Color(0x22000000)
                : const Color(0x06000000),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    codeBadge,
                    style: TextStyle(
                      color: badgeText,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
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
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary(context),
                          ),
                        ),
                        Text(
                          percentage,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: progressColor,
                          ),
                        ),
                      ],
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
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progressValue,
              minHeight: 7,
              backgroundColor: isDark
                  ? const Color(0xFF334155)
                  : const Color(0xFFE2E8F0),
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
            ),
          ),
        ],
      ),
    );
  }
}
