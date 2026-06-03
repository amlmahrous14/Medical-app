import 'package:flutter/material.dart';

class DigestiveDoctorsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Digestive System & Liver")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildDoctorCard(
            "Dr. Khaled Al Sharif",
            "PhD and Consultant of Gastroenterology, Liver and Endoscopy at Kasr Al Ainy Faculty of Medicine",
            "Saturday to Thursday: 11:00 AM - 3:00 PM",
            "Friday: Closed",
            "https://via.placeholder.com/300x200", // صورة مستطيلة
          ),
          _buildDoctorCard(
            "Dr. Mai Amer",
            "Critical liver disease cases - Treatment of liver tumors\nTreatment of digestive system diseases. And bleeding cases",
            "Saturday to Thursday: 4:00 PM - 8:00 PM",
            "Friday: Closed",
            "https://via.placeholder.com/300x200", // صورة مستطيلة
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorCard(String name, String details, String timing, String closed, String imageUrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(imageUrl, height: 150, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal)),
                const SizedBox(height: 5),
                Text(details, style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 10),
                Text(timing, style: const TextStyle(color: Colors.teal, fontSize: 14, fontWeight: FontWeight.bold)),
                Text(closed, style: const TextStyle(color: Colors.red, fontSize: 14)),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () {},
                    child: const Text("Booking", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
