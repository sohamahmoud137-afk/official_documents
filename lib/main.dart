import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniHub Documents',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0F1F), 
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00E5FF), 
          secondary: Color(0xFF0055FF), 
        ),
      ),
      home: const SelectionScreen(),
    );
  }
}

// ================= Screen 1: Selection =================
class SelectionScreen extends StatefulWidget {
  const SelectionScreen({super.key});

  @override
  State<SelectionScreen> createState() => _SelectionScreenState();
}

class _SelectionScreenState extends State<SelectionScreen> {
  String? selectedDoc;
  String? selectedEntity;

  final List<String> documents = ["Proof of Enrollment", "Transcript of Grades", "Course Schedule"];
  final List<String> entities = ["Embassies", "Military Office", "University (Internal)"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Official Documents',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildSectionTitle('1. Select Document Type'),
                      ...documents.map((doc) => _buildSelectionCard(
                        title: doc, 
                        icon: Icons.description_outlined, 
                        isSelected: selectedDoc == doc, 
                        onTap: () => setState(() => selectedDoc = doc)
                      )),
                      const SizedBox(height: 30),
                      _buildSectionTitle('2. Select Destination'),
                      ...entities.map((entity) => _buildSelectionCard(
                        title: entity, 
                        icon: Icons.business_outlined, 
                        isSelected: selectedEntity == entity, 
                        onTap: () => setState(() => selectedEntity = entity)
                      )),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              _buildNeonButton(
                text: 'Proceed to Fees',
                isEnabled: selectedDoc != null && selectedEntity != null,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PaymentScreen(documentType: selectedDoc!, entity: selectedEntity!)),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, top: 10.0),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white70)),
    );
  }

  Widget _buildSelectionCard({required String title, required IconData icon, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF00E5FF).withOpacity(0.1) : const Color(0xFF131C31),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? const Color(0xFF00E5FF) : Colors.white12, width: isSelected ? 1.5 : 1),
          boxShadow: isSelected ? [BoxShadow(color: const Color(0xFF00E5FF).withOpacity(0.2), blurRadius: 15, spreadRadius: 2)] : [],
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? const Color(0xFF00E5FF) : Colors.white54, size: 24),
            const SizedBox(width: 16),
            Expanded(child: Text(title, style: TextStyle(fontSize: 16, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, color: isSelected ? Colors.white : Colors.white70))),
            Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_off, color: isSelected ? const Color(0xFF00E5FF) : Colors.white24),
          ],
        ),
      ),
    );
  }
}

// ================= Screen 2: Payment =================
class PaymentScreen extends StatelessWidget {
  final String documentType;
  final String entity;

  const PaymentScreen({super.key, required this.documentType, required this.entity});

  @override
  Widget build(BuildContext context) {
    const double documentFee = 50.0;
    const double studentBalance = 120.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Confirmation', style: TextStyle(color: Colors.white, fontSize: 20)),
        backgroundColor: const Color(0xFF0A0F1F),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF1E293B), Color(0xFF0F172A)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white12),
                boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 10, offset: Offset(0, 5))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Current Balance', style: TextStyle(color: Colors.white54, fontSize: 14)),
                  SizedBox(height: 8),
                  Text('\$120.00', style: TextStyle(color: Color(0xFF00E5FF), fontSize: 32, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFF131C31), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white12)),
              child: Column(
                children: [
                  _buildRow('Document Type:', documentType),
                  const Divider(color: Colors.white12, height: 30),
                  _buildRow('Destination:', entity),
                  const Divider(color: Colors.white12, height: 30),
                  _buildRow('Fee:', '\$$documentFee.00', isRed: true),
                ],
              ),
            ),
            const Spacer(),
            _buildNeonButton(
              text: 'Pay from Balance',
              isEnabled: studentBalance >= documentFee,
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => PreviewScreen(documentType: documentType, entity: entity)));
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isRed = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 16, color: Colors.white54)),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isRed ? const Color(0xFFFF5252) : Colors.white)),
      ],
    );
  }
}

// ================= Screen 3: Preview =================
class PreviewScreen extends StatelessWidget {
  final String documentType;
  final String entity;

  const PreviewScreen({super.key, required this.documentType, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Preview', style: TextStyle(color: Colors.white, fontSize: 20)),
        backgroundColor: const Color(0xFF0A0F1F),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white, 
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: const Color(0xFF00E5FF).withOpacity(0.2), blurRadius: 20, spreadRadius: 2)],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    children: [
                      Center(
                        child: Transform.rotate(
                          angle: -0.5,
                          child: Text('UNIHUB VERIFIED', style: TextStyle(fontSize: 40, color: Colors.black.withOpacity(0.05), fontWeight: FontWeight.w900)),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(30.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Center(child: Icon(Icons.school, size: 50, color: Color(0xFF0A0F1F))),
                            const SizedBox(height: 10),
                            const Center(child: Text('Delta Technological University', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87))),
                            const Center(child: Text('Student Affairs', style: TextStyle(fontSize: 14, color: Colors.black54))),
                            const SizedBox(height: 40),
                            Center(child: Text(documentType, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0055FF), decoration: TextDecoration.underline))),
                            const SizedBox(height: 40),
                            const Text('This is to certify that the student:', style: TextStyle(fontSize: 16, color: Colors.black87)),
                            const SizedBox(height: 8),
                            const Text('Name: John Doe', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                            const Text('ID: 20231055', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                            const SizedBox(height: 30),
                            Text('Issued to: $entity', style: const TextStyle(fontSize: 16, color: Colors.black87)),
                            const Spacer(),
                            Divider(color: Colors.grey.shade400, thickness: 2),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: const [
                                    Text('Verification Hash:', style: TextStyle(fontSize: 12, color: Colors.black54)),
                                    Text('A8F9-12C4-EF76', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black)),
                                  ],
                                ),
                                Container(
                                  width: 60, height: 60, 
                                  decoration: BoxDecoration(color: Colors.white, border: Border.all(color: Colors.black, width: 2)),
                                  child: const Center(child: Icon(Icons.qr_code, size: 40, color: Colors.black)),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // زر الطباعة والانتقال لشاشة النجاح
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: _buildNeonButton(
              text: 'Confirm & Print',
              icon: Icons.print,
              isEnabled: true,
              onPressed: () {
                // هنا بنروح لشاشة النجاح الجديدة
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => SuccessScreen(documentType: documentType))
                );
              },
            ),
          )
        ],
      ),
    );
  }
}

// ================= Screen 4: Success Result =================
class SuccessScreen extends StatelessWidget {
  final String documentType;
  const SuccessScreen({super.key, required this.documentType});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // أيقونة النجاح
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF00E5FF).withOpacity(0.1),
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: const Color(0xFF00E5FF).withOpacity(0.3), blurRadius: 30, spreadRadius: 10)],
                ),
                child: const Icon(Icons.check_circle_outline, size: 80, color: Color(0xFF00E5FF)),
              ),
              const SizedBox(height: 30),
              
              const Text(
                'Document Extracted Successfully!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text(
                'Your $documentType has been printed and is ready.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.white54),
              ),
              const SizedBox(height: 40),

              // كارت كود التحقق
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF131C31),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  children: [
                    const Text('Verification Code', style: TextStyle(fontSize: 14, color: Colors.white54)),
                    const SizedBox(height: 8),
                    const Text('A8F9-12C4-EF76', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF00E5FF), letterSpacing: 2)),
                  ],
                ),
              ),
              
              const SizedBox(height: 50),
              
              // زر العودة للبداية
              _buildNeonButton(
                text: 'Back to Home',
                isEnabled: true,
                onPressed: () {
                  // بيمسح كل الشاشات اللي فاتت ويرجع للشاشة الأولى
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= Helper: Neon Button =================
Widget _buildNeonButton({required String text, required bool isEnabled, required VoidCallback onPressed, IconData? icon}) {
  return Container(
    width: double.infinity,
    height: 55,
    decoration: BoxDecoration(
      gradient: isEnabled ? const LinearGradient(colors: [Color(0xFF00E5FF), Color(0xFF0055FF)]) : LinearGradient(colors: [Colors.grey.shade800, Colors.grey.shade700]),
      borderRadius: BorderRadius.circular(12),
      boxShadow: isEnabled ? [BoxShadow(color: const Color(0xFF00E5FF).withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 5))] : [],
    ),
    child: ElevatedButton(
      onPressed: isEnabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[Icon(icon, color: Colors.white, size: 22), const SizedBox(width: 10)],
          Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.1)),
        ],
      ),
    ),
  );
}