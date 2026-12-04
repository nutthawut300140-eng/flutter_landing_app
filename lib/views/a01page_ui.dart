import 'package:flutter/material.dart';
import 'a02page_ui.dart';

class A01pageUi extends StatelessWidget {
  const A01pageUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //พื้นหลังสีขาว
      backgroundColor: Colors.white,

      ///SingleChildScrollView เป็นการทำให้ Widget สามารถเลื่อนขึ้นลงได้
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            //chaildren เป็นการเรียกใช้ Widget หลายตัวใน Column เช่น Container,Text,Image
            children: [
              Container(
                width: double.infinity,

                ///กล่องจะเต็มหน้าจะเสมอ
                height: MediaQuery.of(context).size.height * 0.55,

                ///ความสูงของกล่องจะเท่ากับ 55% ของหน้าจอ
                margin: EdgeInsets.only(
                  top: 10.0,
                  left: 10.0,
                  right: 10.0,
                ),

                ///เว้นระยะห่างด้านบนของกล่อง
                decoration: BoxDecoration(
                  color: Color(0xFFF89AEE),

                  ///สีพื้นหลังของกล่อง
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(50.0),
                      bottomRight: Radius.circular(50.0)),

                  ///ทำให้กล่องมีมุมโค้งมน
                ),
                child: Center(
                  child: Image.asset('assets/images/saly-1.png',
                      width: 200.0, height: 280.0),
                ),
              ),
              SizedBox(height: 35.0),
              Text(
                'Dev Family\nFlutter&Dart by SAU',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 26.0,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF464444)),
              ),
              SizedBox(height: 20.0),
              Padding(
                padding: EdgeInsets.only(left: 35.0, right: 35.0),
                child: Text(
                  'Lorem ipsum dolor sit amet consectetur adipisicing elit. Perferendis eum dolorum voluptatibus, autem voluptate laudantium consectetur adipisci? Veritatis corrupti necessitatibus earum quibusdam est vero minus maxime nam eligendi inventore fugiat nemo harum laborum quo quidem quisquam, amet distinctio tempora a odio fugit numquam id similique? Assumenda fuga laborum at repellat similique delectus eligendi ducimus unde eveniet debitis. Illum corporis doloribus soluta delectus asperiores fugit ducimus quod dolore. Aut molestiae et provident aperiam. Voluptatibus praesentium ipsum ut officia nam atque! Ex.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13.0, color: Color(0xFF464444)),
                ),
              ),
              SizedBox(height: 50.0),
              //สร้างปุ่มแนวนอน
              Padding(
                padding: EdgeInsets.only(left: 15.0, right: 15.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('Sign in'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFF89AEE),
                          fixedSize: Size.fromHeight(65.0),
                        ),
                      ),
                    ),
                    SizedBox(width: 20.0),
                    Expanded(
                      child: ElevatedButton(
                        //Navigator.push เป็นการเรียกใช้หน้าต่างใหม่
                        onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => A02pageUi()));},
                        child: Text('Register'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFF3f3f3),
                          fixedSize: Size.fromHeight(65.0),
                        ),
                      ),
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
}
