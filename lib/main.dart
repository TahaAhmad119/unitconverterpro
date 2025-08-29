import 'dart:async';

import 'package:flutter/material.dart';

void main() {
  runApp(UnitConverterApp());
}

class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Unit Converter Pro',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.lightBlue,
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: const Color(0xFFE3F2FD),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF0288D1), // light blue
            foregroundColor: Colors.white,
            elevation: 4,
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Color(0xFF0288D1), width: 2),
            ),
            labelStyle: TextStyle(color: Colors.blueAccent),
          ),
          cardTheme: CardTheme(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
          ),
        ),
        home: SplashScreen(),
    );
  }
}

class UnitConverterHomePage extends StatefulWidget {
  @override
  _UnitConverterHomePageState createState() => _UnitConverterHomePageState();
}

class _UnitConverterHomePageState extends State<UnitConverterHomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Unit Converter Pro'),
        bottom: TabBar(
          controller: _tabController,

          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(icon: Icon(Icons.straighten), text: 'Length'),
            Tab(icon: Icon(Icons.monitor_weight), text: 'Weight'),
            Tab(icon: Icon(Icons.thermostat), text: 'Temperature'),
            Tab(icon: Icon(Icons.attach_money), text: 'Currency'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          LengthConverter(),
          WeightConverter(),
          TemperatureConverter(),
          CurrencyConverter(),
        ],
      ),
    );
  }
}

class LengthConverter extends StatefulWidget {
  @override
  _LengthConverterState createState() => _LengthConverterState();
}

class _LengthConverterState extends State<LengthConverter> {
  final TextEditingController inputController = TextEditingController();
  String fromUnit = 'Meters';
  String toUnit = 'Feet';
  String result = '';

  final Map<String, double> lengthUnits = {
    'Millimeters': 0.001,
    'Centimeters': 0.01,
    'Meters': 1.0,
    'Kilometers': 1000.0,
    'Inches': 0.0254,
    'Feet': 0.3048,
    'Yards': 0.9144,
    'Miles': 1609.344,
  };

  void convert() {
    if (inputController.text.isNotEmpty) {
      double inputValue = double.parse(inputController.text);
      double fromFactor = lengthUnits[fromUnit]!;
      double toFactor = lengthUnits[toUnit]!;
      double resultValue = (inputValue * fromFactor) / toFactor;

      setState(() {
        result = '${resultValue.toStringAsFixed(6)} $toUnit';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.0),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                children: [
                  TextField(
                    controller: inputController,
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Enter value',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => convert(),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: fromUnit,
                          decoration: InputDecoration(
                            labelText: 'From',
                            border: OutlineInputBorder(),
                          ),
                          items: lengthUnits.keys.map((String unit) {
                            return DropdownMenuItem<String>(
                              value: unit,
                              child: Text(unit),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              fromUnit = newValue!;
                              convert();
                            });
                          },
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: toUnit,
                          decoration: InputDecoration(
                            labelText: 'To',
                            border: OutlineInputBorder(),
                          ),
                          items: lengthUnits.keys.map((String unit) {
                            return DropdownMenuItem<String>(
                              value: unit,
                              child: Text(unit),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              toUnit = newValue!;
                              convert();
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          if (result.isNotEmpty) ...[
            Card(
              color: Colors.deepPurple.shade50,
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      'Result',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                    ),
                    SizedBox(height: 10),
                    Text(
                      result,
                      style: TextStyle(fontSize: 24, color: Colors.deepPurple.shade700),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class WeightConverter extends StatefulWidget {
  @override
  _WeightConverterState createState() => _WeightConverterState();
}

class _WeightConverterState extends State<WeightConverter> {
  final TextEditingController inputController = TextEditingController();
  String fromUnit = 'Kilograms';
  String toUnit = 'Pounds';
  String result = '';

  final Map<String, double> weightUnits = {
    'Milligrams': 0.000001,
    'Grams': 0.001,
    'Kilograms': 1.0,
    'Ounces': 0.0283495,
    'Pounds': 0.453592,
    'Stones': 6.35029,
    'Tons': 1000.0,
  };

  void convert() {
    if (inputController.text.isNotEmpty) {
      double inputValue = double.parse(inputController.text);
      double fromFactor = weightUnits[fromUnit]!;
      double toFactor = weightUnits[toUnit]!;
      double resultValue = (inputValue * fromFactor) / toFactor;

      setState(() {
        result = '${resultValue.toStringAsFixed(6)} $toUnit';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.0),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                children: [
                  TextField(
                    controller: inputController,
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Enter value',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => convert(),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: fromUnit,
                          decoration: InputDecoration(
                            labelText: 'From',
                            border: OutlineInputBorder(),
                          ),
                          items: weightUnits.keys.map((String unit) {
                            return DropdownMenuItem<String>(
                              value: unit,
                              child: Text(unit),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              fromUnit = newValue!;
                              convert();
                            });
                          },
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: toUnit,
                          decoration: InputDecoration(
                            labelText: 'To',
                            border: OutlineInputBorder(),
                          ),
                          items: weightUnits.keys.map((String unit) {
                            return DropdownMenuItem<String>(
                              value: unit,
                              child: Text(unit),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              toUnit = newValue!;
                              convert();
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          if (result.isNotEmpty) ...[
            Card(
              color: Colors.indigo.shade50,
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      'Result',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text(
                      result,
                      style: TextStyle(fontSize: 24, color: Colors.indigo),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class TemperatureConverter extends StatefulWidget {
  @override
  _TemperatureConverterState createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  final TextEditingController inputController = TextEditingController();
  String fromUnit = 'Celsius';
  String toUnit = 'Fahrenheit';
  String result = '';

  void convert() {
    if (inputController.text.isNotEmpty) {
      double inputValue = double.parse(inputController.text);
      double resultValue = 0;

      // Convert from input unit to Celsius first
      double celsius = 0;
      switch (fromUnit) {
        case 'Celsius':
          celsius = inputValue;
          break;
        case 'Fahrenheit':
          celsius = (inputValue - 32) * 5 / 9;
          break;
        case 'Kelvin':
          celsius = inputValue - 273.15;
          break;
        case 'Rankine':
          celsius = (inputValue - 491.67) * 5 / 9;
          break;
      }

      // Convert from Celsius to target unit
      switch (toUnit) {
        case 'Celsius':
          resultValue = celsius;
          break;
        case 'Fahrenheit':
          resultValue = celsius * 9 / 5 + 32;
          break;
        case 'Kelvin':
          resultValue = celsius + 273.15;
          break;
        case 'Rankine':
          resultValue = celsius * 9 / 5 + 491.67;
          break;
      }

      setState(() {
        result = '${resultValue.toStringAsFixed(2)} °$toUnit';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.0),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                children: [
                  TextField(
                    controller: inputController,
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Enter temperature',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) => convert(),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: fromUnit,
                          decoration: InputDecoration(
                            labelText: 'From',
                            border: OutlineInputBorder(),
                          ),
                          items: ['Celsius', 'Fahrenheit', 'Kelvin', 'Rankine'].map((String unit) {
                            return DropdownMenuItem<String>(
                              value: unit,
                              child: Text(unit),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              fromUnit = newValue!;
                              convert();
                            });
                          },
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: toUnit,
                          decoration: InputDecoration(
                            labelText: 'To',
                            border: OutlineInputBorder(),
                          ),
                          items: ['Celsius', 'Fahrenheit', 'Kelvin', 'Rankine'].map((String unit) {
                            return DropdownMenuItem<String>(
                              value: unit,
                              child: Text(unit),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              toUnit = newValue!;
                              convert();
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          if (result.isNotEmpty) ...[
            Card(
              color: Colors.indigo.shade50,
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      'Result',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text(
                      result,
                      style: TextStyle(fontSize: 24, color: Colors.indigo),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
          SizedBox(height: 20),
          Card(
            color: Colors.blue.shade50,
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Temperature Reference',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text('Water freezes: 0°C = 32°F = 273.15K', style: TextStyle(fontSize: 12)),
                  Text('Water boils: 100°C = 212°F = 373.15K', style: TextStyle(fontSize: 12)),
                  Text('Absolute zero: -273.15°C = -459.67°F = 0K', style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CurrencyConverter extends StatefulWidget {
  @override
  _CurrencyConverterState createState() => _CurrencyConverterState();
}

class _CurrencyConverterState extends State<CurrencyConverter> {
  final TextEditingController inputController = TextEditingController();
  String fromCurrency = 'USD';
  String toCurrency = 'EUR';
  String result = '';

  // Static exchange rates (as of example date)
  final Map<String, double> exchangeRates = {
    'USD': 1.0,
    'EUR': 0.85,
    'GBP': 0.73,
    'JPY': 110.0,
    'CAD': 1.25,
    'AUD': 1.35,
    'CHF': 0.92,
    'CNY': 6.45,
    'INR': 74.5,
    'KRW': 1180.0,
    'BRL': 5.2,
    'MXN': 20.1,
    'SGD': 1.35,
    'HKD': 7.8,
    'NOK': 8.6,
    'SEK': 8.9,
    'DKK': 6.3,
    'PLN': 3.9,
    'CZK': 21.5,
    'HUF': 295.0,
  };

  void convert() {
    if (inputController.text.isNotEmpty) {
      double inputValue = double.parse(inputController.text);
      double fromRate = exchangeRates[fromCurrency]!;
      double toRate = exchangeRates[toCurrency]!;
      double resultValue = (inputValue / fromRate) * toRate;

      setState(() {
        result = '${resultValue.toStringAsFixed(2)} $toCurrency';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.0),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                children: [
                  TextField(
                    controller: inputController,
                    keyboardType: TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Enter amount',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.attach_money),
                    ),
                    onChanged: (value) => convert(),
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: fromCurrency,
                          decoration: InputDecoration(
                            labelText: 'From',
                            border: OutlineInputBorder(),
                          ),
                          items: exchangeRates.keys.map((String currency) {
                            return DropdownMenuItem<String>(
                              value: currency,
                              child: Text(currency),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              fromCurrency = newValue!;
                              convert();
                            });
                          },
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: toCurrency,
                          decoration: InputDecoration(
                            labelText: 'To',
                            border: OutlineInputBorder(),
                          ),
                          items: exchangeRates.keys.map((String currency) {
                            return DropdownMenuItem<String>(
                              value: currency,
                              child: Text(currency),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              toCurrency = newValue!;
                              convert();
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          if (result.isNotEmpty) ...[
            Card(
              color: Colors.indigo.shade50,
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Text(
                      'Result',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text(
                      result,
                      style: TextStyle(fontSize: 24, color: Colors.indigo),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
          SizedBox(height: 20),
          Card(
            color: Colors.amber.shade50,
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.amber.shade700),
                      SizedBox(width: 8),
                      Text(
                        'Note: Static Exchange Rates',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber.shade700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Exchange rates are static and for demonstration purposes only. For real-time rates, please check financial websites.',
                    style: TextStyle(fontSize: 12, color: Colors.amber.shade700),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => UnitConverterHomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0288D1).withOpacity(0.5), // Deep purple
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                height: 200,
                width: 200,
                child: Image.asset('assets/unitconverterlogo.jpg')),
            const SizedBox(height: 20),
            const Text(
              'Unit Converter Pro',
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 20),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}