import 'package:flutter/material.dart';
import 'emission_calculator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Калькулятор викидів',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: const EmissionScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class EmissionScreen extends StatefulWidget {
  const EmissionScreen({super.key});

  @override
  State<EmissionScreen> createState() => _EmissionScreenState();
}

class _EmissionScreenState extends State<EmissionScreen> {
  final TextEditingController _coalController = TextEditingController();
  final TextEditingController _mazutController = TextEditingController();
  final TextEditingController _gasController = TextEditingController();

  String _results = '';

  void calculateAndDisplay() {
    double coal = double.tryParse(_coalController.text) ?? 0;
    double mazut = double.tryParse(_mazutController.text) ?? 0;
    double gas = double.tryParse(_gasController.text) ?? 0;

    EmissionResults results = EmissionCalculator.calculate(coal, mazut, gas);

    setState(() {
      _results = '''
Показник емісії (вугілля) = ${results.ktvCoal} г/Гдж

Валові викиди шкідливих речовин при спалюванні вугілля = ${results.etvCoal} т

Показник емісії (мазут) = ${results.ktvMazut} г/Гдж

Валові викиди шкідливих речовин при спалюванні мазуту = ${results.etvMazut} т

Показник емісії (природний газ) = ${results.ktvGas} г/Гдж

Валові викиди шкідливих речовин при спалюванні природного газу = ${results.etvGas} т
''';
    });
  }

  void clearFields() {
    setState(() {
      _coalController.clear();
      _mazutController.clear();
      _gasController.clear();
      _results = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Калькулятор валових викидів',
          style: TextStyle(fontSize: 18),
        ),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.teal.shade50, Colors.white],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Заголовок
              Center(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 25),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade100,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.teal.shade400, width: 2),
                  ),
                  child: const Text(
                    'Розрахунок валових викидів шкідливих речовин',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                ),
              ),

              // Поле для вугілля - используем Icons.agriculture или Icons.grain
              _buildInputField(
                label: 'Донецьке газове вугілля марки ГР (т):',
                controller: _coalController,
                icon: Icons.agriculture, // Замена для coal
              ),

              const SizedBox(height: 15),

              // Поле для мазуту
              _buildInputField(
                label: 'Високосірчистий мазут марки 40 (т):',
                controller: _mazutController,
                icon: Icons.local_gas_station, // Замена для oil
              ),

              const SizedBox(height: 15),

              // Поле для газу
              _buildInputField(
                label: 'Природний газ (газопровід Уренгой-Ужгород) (м³):',
                controller: _gasController,
                icon: Icons.local_fire_department,
              ),

              const SizedBox(height: 30),

              // Кнопки
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: calculateAndDisplay,
                    icon: const Icon(Icons.calculate),
                    label: const Text('Розрахувати'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: clearFields,
                    icon: const Icon(Icons.clear_all),
                    label: const Text('Очистити'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Результаты
              if (_results.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.teal.shade300, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Результати розрахунку:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                      const Divider(color: Colors.teal, thickness: 2),
                      const SizedBox(height: 10),
                      Text(
                        _results,
                        style: const TextStyle(fontSize: 16, height: 1.8),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.teal.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.teal),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: label,
                labelStyle: const TextStyle(fontSize: 14, color: Colors.teal),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _coalController.dispose();
    _mazutController.dispose();
    _gasController.dispose();
    super.dispose();
  }
}