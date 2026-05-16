import 'package:flutter/material.dart';

void main() {
  runApp(const BMIApp());
}

class BMIApp extends StatelessWidget {
  const BMIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const InputScreen(),
    );
  }
}

// =====================================================
// INPUT SCREEN
// =====================================================

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final TextEditingController _heightController =
      TextEditingController();

  final TextEditingController _weightController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();

  String _selectedGender = 'Male';

  // BMI Calculation
  void _calculateBMI() {
    if (_formKey.currentState!.validate()) {
      double height =
          double.parse(_heightController.text);

      double weight =
          double.parse(_weightController.text);

      double heightInMeter = height / 100;

      double bmi =
          weight / (heightInMeter * heightInMeter);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            bmi: bmi,
            gender: _selectedGender,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      // =================================================
      // BODY
      // =================================================

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE0F7FA),
              Color(0xFFB2DFDB),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Form(
                  key: _formKey,

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [
                      const Center(
                        child: Text(
                          'Enter Your Details',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // =====================================
                      // HEIGHT
                      // =====================================

                      const Text(
                        'Height (cm)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 8),

                      TextFormField(
                        controller: _heightController,
                        keyboardType:
                            TextInputType.number,

                        decoration: InputDecoration(
                          hintText: 'Enter height',

                          prefixIcon: const Icon(
                            Icons.height,
                            color: Colors.teal,
                          ),

                          filled: true,
                          fillColor: Colors.grey[100],

                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),

                        validator: (value) {
                          if (value == null ||
                              value.isEmpty) {
                            return 'Enter height';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // =====================================
                      // WEIGHT
                      // =====================================

                      const Text(
                        'Weight (kg)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 8),

                      TextFormField(
                        controller: _weightController,
                        keyboardType:
                            TextInputType.number,

                        decoration: InputDecoration(
                          hintText: 'Enter weight',

                          prefixIcon: const Icon(
                            Icons.monitor_weight,
                            color: Colors.teal,
                          ),

                          filled: true,
                          fillColor: Colors.grey[100],

                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),

                        validator: (value) {
                          if (value == null ||
                              value.isEmpty) {
                            return 'Enter weight';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 25),

                      // =====================================
                      // GENDER
                      // =====================================

                      const Text(
                        'Select Gender',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      RadioListTile(
                        activeColor: Colors.teal,
                        title: const Text('Male'),
                        value: 'Male',
                        groupValue: _selectedGender,

                        onChanged: (value) {
                          setState(() {
                            _selectedGender = value!;
                          });
                        },
                      ),

                      RadioListTile(
                        activeColor: Colors.teal,
                        title: const Text('Female'),
                        value: 'Female',
                        groupValue: _selectedGender,

                        onChanged: (value) {
                          setState(() {
                            _selectedGender = value!;
                          });
                        },
                      ),

                      const SizedBox(height: 25),

                      // =====================================
                      // BUTTON
                      // =====================================

                      SizedBox(
                        width: double.infinity,
                        height: 50,

                        child: ElevatedButton(
                          onPressed: _calculateBMI,

                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.teal,

                            foregroundColor:
                                Colors.white,

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                      15),
                            ),
                          ),

                          child: const Text(
                            'Calculate BMI',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================
// RESULT SCREEN
// =====================================================

class ResultScreen extends StatelessWidget {
  final double bmi;
  final String gender;

  const ResultScreen({
    super.key,
    required this.bmi,
    required this.gender,
  });

  // BMI Category
  String getCategory() {
    if (bmi < 18.5) {
      return 'Underweight';
    } else if (bmi < 25) {
      return 'Normal';
    } else {
      return 'Overweight';
    }
  }

  Color getColor() {
    if (bmi < 18.5) {
      return Colors.orange;
    } else if (bmi < 25) {
      return Colors.green;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Result'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE0F7FA),
              Color(0xFFB2DFDB),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Card(
              elevation: 8,

              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(20),
              ),

              child: Padding(
                padding: const EdgeInsets.all(25),

                child: Column(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    Icon(
                      Icons.favorite,
                      color: getColor(),
                      size: 70,
                    ),

                    const SizedBox(height: 20),

                    Text(
                      'Gender: $gender',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Your BMI',
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      bmi.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 55,
                        fontWeight: FontWeight.bold,
                        color: getColor(),
                      ),
                    ),

                    const SizedBox(height: 15),

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        color: getColor(),

                        borderRadius:
                            BorderRadius.circular(20),
                      ),

                      child: Text(
                        getCategory(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.teal,

                          foregroundColor:
                              Colors.white,

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    15),
                          ),
                        ),

                        child: const Text(
                          'Recalculate',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}