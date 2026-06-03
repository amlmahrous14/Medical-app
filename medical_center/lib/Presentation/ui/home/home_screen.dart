import 'package:flutter/material.dart';
import 'package:medical_center/Presentation/ui/home/doctor_appointment.dart';
import 'package:medical_center/Presentation/ui/home/nurse_appointment.dart';
// import 'package:medical_center/Presentation/ui/home/nurse_appointment.dart';
// import 'package:medical_center/Presentation/ui/home/symptom_diagnosis.dart';
// import 'package:medical_center/Presentation/ui/home/guidance_awareness.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CareFirst"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome in your Medical Center",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2, // تقسيم الصفحة إلى عمودين
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.9, // تحسين تناسب الصورة والزر
                children: [
                  _buildCard(context, "Doctor Appointment", "assets/home_screen/doctor_appointment.jpg", DoctorAppointmentScreen()),
                  _buildCard(context, "Nurse Appointment", "assets/home_screen/Nurse_appointment.jpg", NurseAppointmentDetailsScreen()),
                  _buildCard(context, "Symptom to Diagnosis", "assets/home_screen/symptom_to_diagnosis.jpg", DoctorAppointmentScreen()),
                  _buildCard(context, "Guidance & Awareness", "assets/home_screen/guidance_and_awareness.jpg", DoctorAppointmentScreen()),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.circle), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }

  Widget _buildCard(BuildContext context, String title, String imageUrl, Widget page) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(imageUrl, height: 190, width: double.infinity, fit: BoxFit.cover),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, // لون الزر أخضر
                foregroundColor: Colors.white, // لون النص أبيض
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                minimumSize: const Size(double.infinity, 40), // جعل الزر يأخذ العرض بالكامل
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => page));
              },
              child: Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
