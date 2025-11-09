import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Employee {
  final String name;
  final int id;
  final String department;
  final String role;
  final String image;

  Employee({
    required this.name,
    required this.id,
    required this.department,
    required this.role,
    required this.image,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Employee Profiles",
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: EmployeeListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class EmployeeListScreen extends StatelessWidget {
  EmployeeListScreen({super.key});

  final List<Employee> employees = [
    Employee(
        name: "Aarav",
        id: 1001,
        department: "Human Resources",
        role: "HR Manager",
        image: "assets/images/aarav.jpg"),
    Employee(
        name: "Emma",
        id: 1237,
        department: "Finance",
        role: "Finance Officer",
        image: "assets/images/emma.jpg"),
    Employee(
        name: "Neha",
        id: 1457,
        department: "Engineering",
        role: "Software Engineer",
        image: "assets/images/neha.jpg"),
    Employee(
        name: " Vikram",
        id: 2571,
        department: "Management",
        role: "Project Manager",
        image: "assets/images/vikram.jpg"),
  ];

  void _showEmployeeDialog(BuildContext context, Employee emp) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Employee Details"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: ${emp.name}"),
            Text("ID: ${emp.id}"),
            Text("Department: ${emp.department}"),
            Text("Role: ${emp.role}"),
          ],
        ),
        actions: [
          TextButton(
            child: const Text("OK"),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Employee Profiles",
          style: TextStyle(letterSpacing: 2),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent, Colors.indigo],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: employees.length,
        itemBuilder: (context, index) {
          final emp = employees[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(emp.image),
              ),
              title: Text(emp.name),
              subtitle: Text("${emp.role} • ${emp.department}"),
              trailing: IconButton(
                icon: const Icon(Icons.info_outline, color: Colors.indigo),
                onPressed: () => _showEmployeeDialog(context, emp),
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Tapped on ${emp.name}"),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
