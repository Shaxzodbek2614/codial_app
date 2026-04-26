import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:HomePage()
    );
  }
}


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ─── Maydon kontrolerlari ─────────────────────────────────
  final _amountController = TextEditingController(); // Summa
  final _noteController   = TextEditingController(); // Izoh

  // Tanlangan kategoriya (boshlang'ich: 'Ovqat')
  String _selectedCategory = 'Ovqat';

  // Barcha kategoriyalar
  final List<Map<String, dynamic>> _categories = [
    {'name': 'Ovqat',     'icon': Icons.restaurant},
    {'name': 'Transport', 'icon': Icons.directions_bus},
    {'name': 'Oylik',     'icon': Icons.work},
    {'name': 'Taksi',     'icon': Icons.local_taxi},
    {'name': 'Maxsus',    'icon': Icons.star},
  ];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(25),
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Color(0xff031f60),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Umumiy balans",
                        style: TextStyle(color: Colors.white),
                      ),
                      Text(
                        "0 so'm",
                        style: TextStyle(color: Colors.white, fontSize: 30),
                      ),
                      Spacer(),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.all(15),
                              margin: EdgeInsets.only(right: 10),
                              width: double.infinity,
                              height: 70,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                      color: Colors.green.withOpacity(0.5),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Icon(
                                      Icons.arrow_upward,
                                      color: Colors.green,
                                    ),
                                  ),
                                  SizedBox(width: 15),
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Daromad",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      Text(
                                        "0 so'm",
                                        style: TextStyle(
                                          color: Colors.green,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.all(15),
                              margin: EdgeInsets.only(left: 10),
                              width: double.infinity,
                              height: 70,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 30,
                                    height: 30,
                                    decoration: BoxDecoration(
                                      color: Colors.red.withOpacity(0.3),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Icon(
                                      Icons.arrow_downward,
                                      color: Colors.red,
                                    ),
                                  ),
                                  SizedBox(width: 15),
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Xarajat",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      Text(
                                        "0 so'm",
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return Card(
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Icon(
                                  Icons.restaurant,
                                  color: Colors.green,
                                ),
                              ),
                              SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Ovqat",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    "Alisher qarzini berdi",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                  Text(
                                    "23.04.2026 15:09",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                              Spacer(),
                              Text(
                                "+100,000 so'm",
                                style: TextStyle(color: Colors.green),
                              ),
                              SizedBox(width: 10),
                              GestureDetector(
                                onTap: () {},
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 20,
            child: ElevatedButton.icon(
              onPressed: () {
                showModalBottomSheet(
                  isScrollControlled: true,
                    context: context, builder: (context){
                  final keyboard = MediaQuery.of(context).viewInsets.bottom;

                  return Container(
                    padding: EdgeInsets.fromLTRB(20, 16, 20, 20 + keyboard),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min, // Faqat kerakli joy oladi
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // ── Tutqich (handle) ──────────────────────────────
                        Center(
                          child: Container(
                            width: 36, height: 4,
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),

                        // ── Sarlavha ─────────────────────────────────────
                        const Text(
                          'Yangi Tranzaksiya',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 20),

                        // ── Summa maydoni ─────────────────────────────────
                        const Text('Summa (so\'m)',
                            style: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey)),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _amountController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: '0',
                            prefixIcon: const Icon(Icons.monetization_on_outlined),
                            filled: true,
                            fillColor: Colors.grey.shade100,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ── Kategoriya tanlash ────────────────────────────
                        const Text('Kategoriya',
                            style: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey)),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _categories.map((cat) {
                            final isSelected = _selectedCategory == cat['name'];
                            return GestureDetector(
                              onTap: () => setState(() => _selectedCategory = cat['name']),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFF2D2D5E)
                                      : Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(cat['icon'] as IconData,
                                        size: 16,
                                        color: isSelected ? Colors.white : Colors.grey),
                                    const SizedBox(width: 6),
                                    Text(
                                      cat['name'] as String,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: isSelected ? Colors.white : Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),

                        // ── Izoh maydoni ──────────────────────────────────
                        const Text('Izoh (ixtiyoriy)',
                            style: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey)),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _noteController,
                          decoration: InputDecoration(
                            hintText: 'Masalan: tushlik uchun',
                            prefixIcon: const Icon(Icons.notes_outlined),
                            filled: true,
                            fillColor: Colors.grey.shade100,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // ── Daromad / Xarajat tugmalari ───────────────────
                        Row(
                          children: [

                            // Daromad tugmasi
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: (){},
                                icon: const Icon(Icons.arrow_upward),
                                label: const Text('Daromad'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF4ECDC4),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12)),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),

                            // Xarajat tugmasi
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: (){},
                                icon: const Icon(Icons.arrow_downward),
                                label: const Text('Xarajat'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFFF6B6B),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12)),
                                ),
                              ),
                            ),

                          ],
                        ),

                      ],
                    ),
                  );
                });
              },
              label: Text("Yangi tranzaksiya"),
              icon: Icon(Icons.add),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)
                ),
                  backgroundColor: Color(0xff031f60),
                  foregroundColor: Colors.white,
                  minimumSize: Size(180, 50)
              ),
            ),
          ),
        ],
      ),
    );
  }
}

