import 'package:flutter/material.dart';
import 'package:login_page/widgets/input_field.dart';
import 'package:login_page/widgets/option_selector.dart';
import 'package:login_page/widgets/welcome_panel.dart';

enum Gender { male, female }
enum Membership { classic, silver, gold }

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _dobController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _customerIdController = TextEditingController();
  
  Gender? _selectedGender;
  Membership? _selectedMembership;

  @override
  void dispose() {
    _nameController.dispose();
    _dobController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _customerIdController.dispose();
    super.dispose();
  }

  void _handleSave() {
    if (_formKey.currentState?.validate() ?? false) {
      // Handle form submission
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Form saved successfully!')),
      );
    }
  }

  void _handleCancel() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _dobController.clear();
    _emailController.clear();
    _mobileController.clear();
    _customerIdController.clear();
    setState(() {
      _selectedGender = null;
      _selectedMembership = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: Padding(
        padding: const EdgeInsets.all(60),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
          elevation: 5,
          child: Row(
            children: [
              const WelcomePanel(
                imageUrl: 'https://jideguru.github.io/static/img/profile.png',
                title: "Let's get you set up",
                subtitle: "It should only take a couple of minutes to pair with your watch",
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 70,
                    vertical: 40,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        InputField(
                          label: "Name",
                          hint: "Name",
                          controller: _nameController,
                          validator: (value) =>
                              value?.isEmpty ?? true ? 'Required' : null,
                        ),
                        const SizedBox(height: 20),
                        OptionSelector<Gender>(
                          label: "Gender",
                          selectedValue: _selectedGender,
                          onChanged: (value) =>
                              setState(() => _selectedGender = value),
                          options: const [
                            SelectorOption(
                              label: "Male",
                              icon: Icons.face,
                              value: Gender.male,
                            ),
                            SelectorOption(
                              label: "Female",
                              icon: Icons.face,
                              value: Gender.female,
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        InputField(
                          label: "Date of birth",
                          hint: "01/02/1986",
                          controller: _dobController,
                        ),
                        const SizedBox(height: 20),
                        InputField(
                          label: "Email",
                          hint: "yo@seethat.com",
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value?.isEmpty ?? true) return 'Required';
                            if (!value!.contains('@')) return 'Invalid email';
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        InputField(
                          label: "Mobile",
                          hint: "+22994684468",
                          controller: _mobileController,
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 20),
                        InputField(
                          label: "Customer ID",
                          hint: "22223311111",
                          controller: _customerIdController,
                        ),
                        const SizedBox(height: 40),
                        OptionSelector<Membership>(
                          label: "Membership",
                          selectedValue: _selectedMembership,
                          onChanged: (value) =>
                              setState(() => _selectedMembership = value),
                          options: const [
                            SelectorOption(
                              label: "Classic",
                              icon: Icons.account_balance_wallet,
                              value: Membership.classic,
                            ),
                            SelectorOption(
                              label: "Silver",
                              icon: Icons.account_balance_wallet,
                              value: Membership.silver,
                            ),
                            SelectorOption(
                              label: "Gold",
                              icon: Icons.account_balance_wallet,
                              value: Membership.gold,
                            ),
                          ],
                        ),
                        const SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: _handleCancel,
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.grey[200],
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                              ),
                              child: const Text("Cancel"),
                            ),
                            const SizedBox(width: 20),
                            ElevatedButton(
                              onPressed: _handleSave,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.greenAccent,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                              ),
                              child: const Text(
                                "Save",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
