class AttendanceData {
  static final Map<String, List<bool>> _attendance = {
    "stu101": [],
    "stu102": [],
    "stu103": [],
    "stu104": [],
    "stu105": [],
  };

  static List<String> get students => _attendance.keys.toList();

  static void markPresent(String id) {
    _attendance[id]?.add(true);
  }

  static void markAbsent(String id) {
    _attendance[id]?.add(false);
  }

  static double getPercentage(String id) {
    final list = _attendance[id];
    if (list == null || list.isEmpty) return 0;
    final presentCount = list.where((e) => e).length;
    return (presentCount / list.length) * 100;
  }

  static int getAttended(String id) {
    final list = _attendance[id];
    return list?.where((e) => e).length ?? 0;
  }

  static int getTotal(String id) {
    return _attendance[id]?.length ?? 0;
  }

  static Map<String, double> getAllPercentages() {
    return {
      for (var stu in students) stu: getPercentage(stu),
    };
  }
}
