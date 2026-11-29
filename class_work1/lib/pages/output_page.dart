import 'package:flutter/material.dart';

class StudentDetails extends StatefulWidget {
  const StudentDetails({super.key});

  @override
  State<StudentDetails> createState() => _StudentDetailsState();
}

class _StudentDetailsState extends State<StudentDetails> {
  final TextEditingController firstName = TextEditingController();
  final TextEditingController lastName = TextEditingController();

  String gender = 'Male';
  String department = 'IT';

  @override
  void dispose() {
    firstName.dispose();
    lastName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: firstName,
              decoration: const InputDecoration(
                labelText: 'First Name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: lastName,
              decoration: const InputDecoration(
                labelText: 'Last Name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Gender',
              style: TextStyle(fontSize: 16),
            ),

            Row(
              children: [
                Radio<String>(
                  value: 'Male',
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),
                const Text('Male'),

                Radio<String>(
                  value: 'Female',
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),
                const Text('Female'),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              'Department',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: department,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'IT',
                  child: Text('IT'),
                ),
                DropdownMenuItem(
                  value: 'SALES',
                  child: Text('SALES'),
                ),
                DropdownMenuItem(
                  value: 'FINANCE',
                  child: Text('FINANCE'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  department = value!;
                });
              },
            ),

            const SizedBox(height: 25),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (firstName.text.isEmpty ||
                      lastName.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please enter all details'),
                      ),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OutputPage(
                          firstName: firstName.text,
                          lastName: lastName.text,
                          gender: gender,
                          department: department,
                        ),
                      ),
                    );
                  }
                },
                child: const Text('Display Details'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OutputPage extends StatelessWidget {
  const OutputPage({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.department,
  });

  final String firstName;
  final String lastName;
  final String gender;
  final String department;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details Output'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('First Name: $firstName'),
            const SizedBox(height: 10),
            Text('Last Name: $lastName'),
            const SizedBox(height: 10),
            Text('Gender: $gender'),
            const SizedBox(height: 10),
            Text('Department: $department'),
          ],
        ),
      ),
    );
  }
}