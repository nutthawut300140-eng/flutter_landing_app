import 'package:flutter/material.dart';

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
                  'Lorem ipsum dolor sit amet consectetur adipisicing elit. Dolorum ab, et placeat dolor, blanditiis repudiandae odit perspiciatis provident perferendis quae saepe voluptates obcaecati eligendi, iure ipsam. Vel non harum nobis, quibusdam neque ipsum corporis, illo, expedita quos eius voluptate eos tempora dicta veritatis corrupti. Inventore dolores consequuntur quisquam quos tenetur, autem reiciendis, corporis veniam omnis exercitationem aperiam maxime magni sit earum aut! Aliquid maiores sit sequi accusamus quisquam dolore deleniti facere quasi rem vero, consequuntur nostrum, amet ratione recusandae neque voluptate mollitia, aliquam adipisci! Minima rem qui tempore? Repellat sed ipsum repellendus eveniet animi similique ullam eos, perferendis officia recusandae?',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13.0, color: Color(0xFF464444)),
                ),
              ),
              SizedBox(height: 50.0),

            ],
          ),
        ),
      ),
    );
  }
}
