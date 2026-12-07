import 'package:flutter/material.dart';
import 'a01page_ui.dart';
import 'b01page_ui.dart';

class HomeUi extends StatelessWidget {
  const HomeUi({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      //พื้นหลังสีม่วง
      backgroundColor: Color(0xFF330059
      ),
      //ทำหน้าที่ทำให้ Widget เป็นแนวตั้ง และกึ่งกลางทั้งหน้า 
      body: Center(child: Column(
        mainAxisAlignment:MainAxisAlignment.center,
        //chaildren เป็นการเรียกใช้ Widget หลายตัวใน Column รูปภาพและข้อความ
        children:[Image.asset(
        'assets/images/logo.png',
          width: 260.0,
        ),
        //SizedBox เป็นการเว้นระยะห่างระหว่าง Widget
  SizedBox(height: 50.0),
    /// สร้างปุ่มปุ่มกดA
      ElevatedButton(
        //onPressed ทำหน้าที่เมื่อใช้นิ้วแตะปัดไปที่ปุ่มจะทำงานตามที่กำหนด
        onPressed:() {
          //Navigator.push เป็นการเรียกใช้หน้าต่างใหม่
          Navigator.push(context, MaterialPageRoute(builder: (context) => A01pageUi()));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFF89AEE), //สีพื้นหลังปุ่ม
          fixedSize: Size(300.0, 65.0),//ขนาดปุ่ม
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),//ทำให้ปุ่มมีมุมโค้งมน
          ),
        ),
        //child เป็นการเรียกใช้ Widget ข้อความที่อยู่ในปุ่ม
        child: Text('Go to A Page',
         style: TextStyle(color: Colors.white,fontSize: 16.0,fontWeight: FontWeight.bold
          ),
        ),
      ),
      SizedBox(height: 30.0),
   /// สร้างปุ่มปุ่มกดB
      ElevatedButton(
        //onPressed ทำหน้าที่เมื่อใช้นิ้วแตะปัดไปที่ปุ่มจะทำงานตามที่กำหนด
        onPressed:() {
          //Navigator.push เป็นการเรียกใช้หน้าต่างใหม่
          Navigator.push(context, MaterialPageRoute(builder: (context) => B01pageUi()));
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF1F41BB), //สีพื้นหลังปุ่ม
          fixedSize: Size(300.0, 65.0),//ขนาดปุ่ม
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),//ทำให้ปุ่มมีมุมโค้งมน
          ),
        ),
        //child เป็นการเรียกใช้ Widget ข้อความที่อยู่ในปุ่ม
        child: Text('Go to B Page',
         style: TextStyle(color: Colors.white,fontSize: 16.0,fontWeight: FontWeight.bold
          ),
        ),
      ),
      SizedBox(height: 30.0),
        ],
      ),
      ),
    
    );
  }
}