class Task {
  final String taskName;
  final String description;
  final DateTime taskTime;
  final bool isDone;

  Task(
    this.taskName,
    this.description,
    this.taskTime,
    this.isDone,
  );
}

List<Task> listTask = [
  Task(
    'Pajak Restoran',
    'Katering ',
    DateTime(2022, 9, 26, 7, 30),
    false,
  ),
  Task(
    'Pajak Restoran',
    'Kopi Kenangan',
    DateTime(2022, 9, 26, 10, 00),
    false,
  ),
  Task(
    'Pajak Restoran',
    'Nasi Kuning',
    DateTime(2022, 9, 26, 12, 30),
    false,
  ),
  Task(
    'Pajak Restoran',
    'Nasi Tumpeng',
    DateTime(2022, 9, 26, 15, 30),
    false,
  ),
  Task(
    'Pajak Restoran',
    'Air Mineral',
    DateTime(2022, 9, 26, 17),
    false,
  ),
  Task(
    'Pajak Restoran',
    'Warung Barokah',
    DateTime(2022, 9, 26, 19),
    false,
  ),
  Task(
    'Jemput Anak',
    'Lewat jalan adipati',
    DateTime(2022, 9, 26, 11),
    false,
  ),
];
