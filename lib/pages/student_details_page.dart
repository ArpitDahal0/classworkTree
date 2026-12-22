import 'package:material_ui/material_ui.dart';

import '../models/student.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  final List<Student> _students = [
    const Student(name: 'Aarav Sharma', id: 'STU001', courseName: 'BSc CSIT'),
    const Student(name: 'Sita Rai', id: 'STU002', courseName: 'BCA'),
    const Student(name: 'Nabin Thapa', id: 'STU003', courseName: 'BSc CSIT'),
    const Student(name: 'Mina Gurung', id: 'STU004', courseName: 'BIM'),
  ];

  Future<void> _confirmDelete(Student student) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Student?'),
        content: const Text('Are you sure you want to delete this student?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete == true && mounted) {
      setState(() {
        _students.remove(student);
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('${student.name} was deleted.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details')),
      body: _students.isEmpty
          ? const Center(child: Text('No students to display.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _students.length,
              itemBuilder: (context, index) {
                final student = _students[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(student.name.substring(0, 1)),
                    ),
                    title: Text(student.name),
                    subtitle: Text(
                      'ID: ${student.id}\nCourse: ${student.courseName}',
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      tooltip: 'Delete ${student.name}',
                      icon: const Icon(Icons.delete_outline),
                      color: Theme.of(context).colorScheme.error,
                      onPressed: () => _confirmDelete(student),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
