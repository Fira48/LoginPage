import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:login_page/constants.dart';
import 'package:login_page/widgets/input_field.dart';
import 'package:login_page/widgets/membership.dart';
import 'package:login_page/widgets/gender.dart';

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

  String? _selectedGender;
  String? _selectedMembership;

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
      // Form is valid, process the data
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile saved successfully!'),
          backgroundColor: kSuccessColor,
        ),
      );
    }
  }

  void _handleCancel() {
    // Clear all fields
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
      backgroundColor: kBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(kPaddingLarge),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kBorderRadiusLarge),
          ),
          elevation: 5.0,
          child: Row(
            children: <Widget>[
              Expanded(
                flex: 1,
                child: Container(
                  color: kAccentColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: kPaddingMedium,
                    vertical: kPaddingXLarge,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      CircleAvatar(
                        backgroundColor: Colors.black87,
                        radius: kAvatarRadiusLarge,
                        child: CachedNetworkImage(
                          imageUrl: 'https://jideguru.github.io/static/img/profile.png',
                          imageBuilder: (context, imageProvider) => Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          placeholder: (context, url) => const CircularProgressIndicator(),
                          errorWidget: (context, url, error) => const Icon(
                            Icons.person,
                            size: 50,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: kSpacingXLarge),
                      const Text(
                        "Let's get you set up",
                        style: TextStyle(
                          fontSize: kTextSizeLarge,
                          fontWeight: FontWeight.w900,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 5.0),
                      const Text(
                        "It should only take a couple of minutes to pair with your watch",
                        style: TextStyle(fontSize: kTextSizeMedium),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: kPaddingMedium),
                      const CircleAvatar(
                        backgroundColor: Colors.black87,
                        child: Text(
                          ">",
                          style: TextStyle(color: kAccentColor),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: kPaddingXLarge,
                    vertical: kSpacingLarge,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: <Widget>[
                        InputField(
                          label: "Name",
                          hint: "Name",
                          controller: _nameController,
                        ),
                        const SizedBox(height: kSpacingMedium),
                        Gender(
                          onChanged: (value) {
                            setState(() {
                              _selectedGender = value;
                            });
                          },
                        ),
                        const SizedBox(height: kSpacingMedium),
                        InputField(
                          label: "Date of birth",
                          hint: "01/02/1986",
                          controller: _dobController,
                        ),
                        const SizedBox(height: kSpacingMedium),
                        InputField(
                          label: "Email",
                          hint: "yo@seethat.com",
                          controller: _emailController,
                        ),
                        const SizedBox(height: kSpacingMedium),
                        InputField(
                          label: "Mobile",
                          hint: "+22994684468",
                          controller: _mobileController,
                        ),
                        const SizedBox(height: kSpacingMedium),
                        InputField(
                          label: "Customer ID",
                          hint: "22223311111",
                          controller: _customerIdController,
                        ),
                        const SizedBox(height: kSpacingLarge),
                        Membership(
                          onChanged: (value) {
                            setState(() {
                              _selectedMembership = value;
                            });
                          },
                        ),
                        const SizedBox(height: kSpacingLarge),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            TextButton(
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.grey[200],
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24.0,
                                  vertical: 12.0,
                                ),
                              ),
                              onPressed: _handleCancel,
                              child: const Text("Cancel"),
                            ),
                            const SizedBox(width: kSpacingMedium),
                            TextButton(
                              style: TextButton.styleFrom(
                                backgroundColor: kSuccessColor,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24.0,
                                  vertical: 12.0,
                                ),
                              ),
                              onPressed: _handleSave,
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
