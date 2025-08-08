import 'package:flutter/material.dart'; //임포트로 Dart 패키지 사용하기
import 'dart:math'; //임포트로 Dart SDK 모듈 사용하기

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
  final Random random = Random(); // Random 클래스의 인스턴스를 생성합니다.
  HomeScreen({super.key}); // 위 final의 영향 때문에 const 삭제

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
              Colors.deepPurple, // 시작 색상 (연한 deepPurple)
              Colors.pinkAccent, // 끝 색상 (진한 deepPurple)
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
                  shadows: [
                    Shadow(
                      blurRadius: 10.0, // 그림자 흐림 정도
                      color: Color.fromARGB(100, 0, 0, 0), // 그림자 색상
                      offset: Offset(5.0, 5.0), // 그림자 위치
                    ),
                  ], // shodows
                ),
              ),
            ),
            //사용자 이름과 이메일이 들어갈 컨테이너를 만든다.(아래)
            Container(
              margin: EdgeInsets.all(16.0), // 컨테이너 바깥쪽 여백 추가
              padding: EdgeInsets.all(16.0), // 여기에 padding 속성 추가
              decoration: BoxDecoration(
                gradient: LinearGradient( // 그라데이션 추가
                  colors: [
                    Colors.deepPurple.shade300, // 연한 deepPurple
                    Colors.pink.shade200        // 연한 pink
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20.0), // 둥근 모서리의 반지름을 늘려 더 둥글게 만듭니다.
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3), // 그림자 색상 및 투명도 조절
                    spreadRadius: 3, // 그림자 확산 반경을 약간 늘립니다.
                    blurRadius: 7, // 그림자 흐림 반경을 약간 늘립니다.
                    offset: Offset(0, 4), // 그림자 위치 (수평, 수직) - y축으로 조금 더 내립니다.
                  ),
                ],
              ),
              child: Column(
                // 1Column(칸)아래 4Row(줄)로 구성
                children: [
                  Row(
                    children: [
                      Icon(Icons.person, color: Colors.tealAccent, size: 24), // 아이콘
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
                  SizedBox(height: 16.0), // Row와 Row 사이의 간격
                  Row(
                    children: [
                      Icon(Icons.email, color: Colors.lightBlue, size: 24), // 아이콘
                      SizedBox(width: 8.0), // 아이콘과 텍스트 사이의 간격
                      Text(
                        'Email:',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ], // children
                  ), // Row3
                  Row(
                    children: [
                      Text(
                        'kmiilguk@knou.ac.kr',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                        ),
                      ),
                    ], // children
                  ), // Row4
                ], // children
              ),
            ),
            //팔로우 수와 좋아요 수가 들어갈 컨테이너를 만든다.(아래)
            Container(
              padding: EdgeInsets.all(16.0), // 여기에 padding 속성 추가
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly, // 균등하게 배치
                // 1Row(줄)아래 3Column(칸)로 구성
                children: [
                  Column(
                    children: [
                      Icon(Icons.people, color: Colors.amberAccent, size: 36.0), // 아이콘
                      SizedBox(height: 8.0), // 아이콘과 텍스트 사이의 간격
                      Text(
                        'Followers',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                        ),
                      ),
                      Text(
                        '${random.nextInt(10000)}', // 10000을 넘지 않는 임의의 수를 생성합니다.
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                        ),
                      ),
                    ], // children
                  ), // Column1
                  Column(
                    children: [
                      Icon(Icons.people_outline, color: Colors.pinkAccent, size: 36.0), // 아이콘
                      SizedBox(height: 8.0), // 아이콘과 텍스트 사이의 간격
                      Text(
                        'Following',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                        ),
                      ),
                      Text(
                        '${random.nextInt(10000)}', // 10000을 넘지 않는 임의의 수를 생성합니다.
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                        ),
                      ),
                    ], // children
                  ), // Column2
                  Column(
                    children: [
                      Icon(Icons.favorite, color: Colors.redAccent, size: 36.0), // 아이콘
                      SizedBox(height: 8.0), // 아이콘과 텍스트 사이의 간격
                      Text(
                        'Likes',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                        ),
                      ),
                      Text(
                        '${random.nextInt(10000)}', // 10000을 넘지 않는 임의의 수를 생성합니다.
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                        ),
                      ),
                    ], // children
                  ), // Column3
                ], // children
              ),
            ),
          ], // children
        ),
      ),
    );
  } // build
} // HomeScreen
