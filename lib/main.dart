import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          backgroundColor: Color(0xFFFFF8DC), // พื้นหลังสีครีมอ่อน
          appBar: AppBar(
            title: Text(
              "ร้านอาหารไทยโบราณ",
              style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: Color(0xFFD32F2F), // สีแดงเข้มของร้านอาหาร
            bottom: TabBar(
              indicatorColor: Colors.white,
              tabs: [
                Tab(icon: Icon(Icons.restaurant_menu), text: "เมนู"),
                Tab(icon: Icon(Icons.location_on), text: "ที่ตั้ง"),
                Tab(icon: Icon(Icons.phone), text: "ติดต่อ"),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              // เมนู
              ListView(
                padding: EdgeInsets.all(16),
                children: [
                  Text(
                    "เมนูยอดนิยม",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD32F2F),
                    ),
                  ),
                  SizedBox(height: 0),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      "https://images.unsplash.com/photo-1562565652-a0d8f0c59eb4?w=500&auto=format&fit=crop&q=60",
                      height: 300,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 10),
                  menuItem("ผัดไทย", 60, Icons.restaurant),
                  SizedBox(height: 20),
                  Text(
                    "เมนูทั่วไป",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD32F2F),
                    ),
                  ),
                  menuItem("ต้มยำกุ้ง", 120, Icons.soup_kitchen),
                  menuItem("ส้มตำ", 50, Icons.restaurant_menu),
                  menuItem("ข้าวผัด", 55, Icons.rice_bowl),
                  menuItem("แกงเขียวหวาน", 80, Icons.ramen_dining),
                  menuItem("ข้าวเหนียวมะม่วง", 60, Icons.cake),
                ],
              ),

              // ที่ตั้ง
              SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        "https://images.unsplash.com/photo-1568036193587-84226a9c5a1b?q=80&w=706&auto=format&fit=crop",
                        height: 300,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 20),
                    Icon(Icons.location_on, size: 70, color: Color(0xFFD32F2F)),
                    SizedBox(height: 10),
                    Text(
                      "ร้านอาหารไทยโบราณ\n123 ถนนสุขุมวิท แขวงคลองเตย เขตคลองเตย กรุงเทพฯ 10110",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF8B0000),
                      ),
                    ),
                  ],
                ),
              ),

              // ติดต่อ
              SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        "https://images.unsplash.com/photo-1565277441243-2be39689f95b?q=80&w=729&auto=format&fit=crop",
                        height: 300,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 20),
                    Icon(Icons.phone, size: 70, color: Color(0xFFD32F2F)),
                    SizedBox(height: 10),
                    Text(
                      "โทร: 02-123-4567",
                      style: TextStyle(
                        fontSize: 20,
                        color: Color(0xFF8B0000),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "เปิดทุกวัน 10:00 - 21:00 น.",
                      style: TextStyle(fontSize: 18, color: Color(0xFF8B0000)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

// ฟังก์ชันช่วยสร้างรายการเมนูให้สวยงาม
Widget menuItem(String name, int price, IconData icon) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: EdgeInsets.symmetric(vertical: 8),
    child: ListTile(
      leading: Icon(icon, color: Color(0xFFD32F2F), size: 30),
      title: Text(
        name,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: Color(0xFF8B0000),
        ),
      ),
      subtitle: Text(
        "ราคา $price บาท",
        style: TextStyle(color: Colors.grey[700]),
      ),
    ),
  );
}
