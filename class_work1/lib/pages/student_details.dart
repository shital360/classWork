
import 'package:material_ui/material_ui.dart';
 
class StudentDetails extends StatefulWidget {
  const StudentDetails({super.key});
 
  @override
  State<StudentDetails> createState() => _StudentDetailsState();
}
 
class _StudentDetailsState extends State<StudentDetails> {
  final TextEditingController firstname = TextEditingController();
  final TextEditingController lastname = TextEditingController();
  final _gap = SizedBox(height: 8);
  String gender = "Male";
  String department = "IT";
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Details")),
      body: Column(
        children: [
          TextFormField(
            controller: firstname,
            decoration: InputDecoration(
              labelText: "Enter first name",
              border: OutlineInputBorder(),
            ),
          ),
 
          _gap,
 
          TextFormField(
            controller: lastname,
            decoration: InputDecoration(
              labelText: "Enter last name",
              border: OutlineInputBorder(),
            ),
          ),
 
          _gap,
 
          Text("Gender"),
 
          RadioGroup<String>(
            groupValue: gender,
            onChanged: (value) {
              setState(() {
                gender = value!;
              });
            },
            child: Row(
              children: [
                Radio<String>(value: "Male"),
                Text("Male"),
 
                Radio<String>(value: "Female"),
                Text("Female"),
              ],
            ),
          ),
 
          _gap,
 
          DropdownButtonFormField<String>(
            initialValue: department,
            decoration: InputDecoration(
              labelText: "Select Department",
              border: OutlineInputBorder(),
            ),
            items: [
              DropdownMenuItem(value: "IT", child: Text("IT")),
              DropdownMenuItem(value: "Finance", child: Text("Finance")),
              DropdownMenuItem(value: "Sales", child: Text("Sales")),
            ],
            onChanged: (value) {
              setState(() {
                department = value!;
              });
            },
          ),
 
          ElevatedButton(
            onPressed: () {
              //Navigator
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => StudentDetails()),
              );
            },
            child: Text("Display details"),
          ),
        ],
      ),
    );
  }
}
 
 