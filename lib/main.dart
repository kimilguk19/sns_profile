import 'package:flutter/material.dart'; //임포트로 패키지 사용하기

// main()함수는 앱 실행 지점
void main() {
  // MyApp(사용자가 만든 클래스)를 생성자 객체로 만든 후 앱 실행
  runApp(const MyApp());
}

/**
 * 화면요소인 위젯으로 App 초기화면 만들기
 *////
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
      home: Scaffold(
        //스캐폴드는 구글에서 제공해 주는 미리 구현된 틀을 말한다.
        appBar: AppBar(title: Text('SNS 프로필')),
        body: Center(child: Text('안녕, 플러터!')),
      ),
    );
  } //build
} //MyApp
