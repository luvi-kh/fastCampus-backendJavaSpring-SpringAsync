#!/bin/bash

# 1. 실행 중인 기존 프로세스가 있다면 종료
pkill -f "Prac_Aysnc" || true
pkill -f "prac_aysnc" || true
sleep 1

# 2. Gradle 빌드 (테스트 제외)
./gradlew clean bootJar -x test

# 3. 빌드된 JAR 파일 경로 찾기
JAR_FILE=$(find build/libs -name "*.jar" ! -name "*-plain.jar" | head -n 1)

if [ -z "$JAR_FILE" ]; then
    echo "빌드된 JAR 파일을 찾을 수 없습니다."
    exit 1
fi

# 4. 포그라운드 실행 (터미널에 바로 Spring 로그 출력)
echo "실행 파일: $JAR_FILE"
java -jar "$JAR_FILE"
#nohup java -jar "$JAR_FILE" > app.log 2>&1 &
