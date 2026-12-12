// one course, the list below is used by the tab now and the detail page later
class Course {
  final String id;
  final String code;
  final String title;
  const Course({required this.id, required this.code, required this.title});
}

// at least six courses like the lab says
const courses = [
  Course(id: '1', code: 'MOBPROG', title: 'Mobile App Development'),
  Course(id: '2', code: 'DATAMA1', title: 'Data Management 1'),
  Course(id: '3', code: 'NETWORK1', title: 'Networking Fundamentals'),
  Course(id: '4', code: 'OPSYS', title: 'Operating Systems'),
  Course(id: '5', code: 'WEBDEV', title: 'Web Development'),
  Course(id: '6', code: 'SYSADMIN', title: 'Systems Administration'),
];

// finds a course by id, null if there is no match
Course? findCourse(String id) {
  for (final course in courses) {
    if (course.id == id) return course;
  }
  return null;
}
