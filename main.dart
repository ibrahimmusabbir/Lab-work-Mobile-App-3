import 'package:flutter/material.dart';

void main() {
  runApp(FormPracticeApp());
}

class FormPracticeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: FormPage());
  }
}

class FormPage extends StatefulWidget {
  @override
  _FormPageState createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final nameController = TextEditingController();
  final rollController = TextEditingController();
  final regController = TextEditingController();
  final phoneController = TextEditingController();
  final aboutController = TextEditingController();

  String? bloodGroup;
  String? gender;

  Map<String, String> submittedData = {};

  void handleSubmit() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        submittedData = {
          "Name": nameController.text,
          "Roll": rollController.text,
          "Registration": regController.text,
          "Blood Group": bloodGroup ?? "Not selected",
          "Gender": gender ?? "Not selected",
          "Phone": phoneController.text,
          "About": aboutController.text,
        };
      });

      // Reset form
      _formKey.currentState!.reset();
      nameController.clear();
      rollController.clear();
      regController.clear();
      phoneController.clear();
      aboutController.clear();
      bloodGroup = null;
      gender = null;
    }
  }

  Widget buildTextField(String label, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
      validator: (value) => value == null || value.isEmpty ? "Required" : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Form Practice")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  buildTextField("Name", nameController),

                  SizedBox(height: 10),

                  // Side-by-side row
                  Row(
                    children: [
                      Expanded(child: buildTextField("Roll", rollController)),
                      SizedBox(width: 10),
                      Expanded(
                        child: buildTextField("Registration", regController),
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  // Blood Group Dropdown
                  DropdownButtonFormField<String>(
                    value: bloodGroup,
                    hint: Text("Select Blood Group"),
                    items: ["A+", "B+", "O+", "AB+", "A-", "B-", "O-", "AB-"]
                        .map((e) => DropdownMenuItem(child: Text(e), value: e))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        bloodGroup = value;
                      });
                    },
                  ),

                  SizedBox(height: 10),

                  // Gender Radio
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Gender"),
                      Row(
                        children: [
                          Radio(
                            value: "Male",
                            groupValue: gender,
                            onChanged: (value) {
                              setState(() {
                                gender = value.toString();
                              });
                            },
                          ),
                          Text("Male"),
                          Radio(
                            value: "Female",
                            groupValue: gender,
                            onChanged: (value) {
                              setState(() {
                                gender = value.toString();
                              });
                            },
                          ),
                          Text("Female"),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 10),

                  buildTextField("Phone", phoneController),

                  SizedBox(height: 10),

                  TextFormField(
                    controller: aboutController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: "About Me",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  SizedBox(height: 15),

                  ElevatedButton(
                    onPressed: handleSubmit,
                    child: Text("Submit"),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Output Section
            if (submittedData.isNotEmpty)
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: submittedData.entries.map((entry) {
                    return Text(
                      "${entry.key}: ${entry.value}",
                      style: TextStyle(fontSize: 16),
                    );
                  }).toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
