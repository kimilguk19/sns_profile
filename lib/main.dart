import 'package:flutter/material.dart'; //임포트로 패키지 사용하기

// main()함수는 앱 실행 지점
void main() {
  // MyApp(사용자가 만든 클래스)를 생성자 객체로 만든 후 앱 실행
  runApp(const MyApp());
}

/**
 * 화면요소인 위젯으로 App 초기화면 만들기
 */
///
class MyApp extends StatelessWidget {
  //생성자 호출시 네임드 파라미터를 사용한다.
  //앱실행시 고유값을 부여하는 절차로 없어도 실행된다.
  const MyApp({super.key}); //const상수로 실행시 속도Up됨

  @override
  Widget build(BuildContext context) {
    //위젯클래스를 반환하는 즉, 화면을 만드는 빌드메서드로 시작
    return MaterialApp(
      //머티어리얼앱 위젯에 구조를 만들어 리턴하면 화면이 구현 된다.
      debugShowCheckedModeBanner: false, // 디버그 배너 숨기기
      home: HomeScreen(), // HomeScreen 위젯을 사용합니다.
    );
  } //build
} //MyApp

// Scaffold를 포함하는 새로운 StatelessWidget을 만듭니다.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        /*
         * *제미나이를 사용하여 내부 색상을 deepPurple로 설정하고,
         * 그라디언트를 topLeft에서 bottomRight로 설정 해줘.
         */
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.deepPurple.shade300, // 시작 색상 (연한 deepPurple)
              Colors.deepPurple.shade900, // 끝 색상 (진한 deepPurple)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // 세로 방향으로 가운데 정렬
          children: [
            Center(
              child: Text(
                'SNS Profile',
                style: TextStyle(
                  color: Colors.white, // 글자색 흰색
                  fontSize: 24, // 폰트 크기 24
                  fontWeight: FontWeight.bold, // 폰트 굵기 두껍게
                ),
              ),
            ),
            //사용자 이름과 이메일이 들어갈 컨테이너를 만든다.(아래)
            Container(
              child: Column(
                // 1Column(칸)아래 4Row(줄)로 구성
                children: [
                  Row(
                    children: [
                      Icon(Icons.person, color: Colors.white, size: 24), // 아이콘
                      SizedBox(width: 8.0), // 아이콘과 텍스트 사이의 간격
                      Text(
                        'Username:',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ], // children
                  ), // Row1
                  Row(
                    children: [
                      Text(
                        '김일국',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                        ),
                      ),
                    ], // children
                  ), // Row2
                  Row(), // Row3
                  Row(), // Row4
                ], // children
              ),
            ),
            //팔로우 수와 좋아요 수가 들어갈 컨테이너를 만든다.(아래)
            Container(
              child: Row(
                // 1Row(줄)아래 3Column(칸)로 구성
                children: [
                  Column(), // Column1
                  Column(), // Column2
                  Column(), // Column3
                ], // children
              ),
            ),
          ], // children
        ),
      ),
    );
  } // build
} // HomeScreen
