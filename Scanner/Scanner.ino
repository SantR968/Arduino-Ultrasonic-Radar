#include <Servo.h>

Servo motor;
const int TRIG = 7, ECHO = 8, SIGNAL = 9;
int angleDeg = 15, stepDeg = 2;

void setup() {
  Serial.begin(9600);
  pinMode(TRIG, OUTPUT);
  pinMode(ECHO, INPUT);
  motor.attach(SIGNAL);
  motor.write(angleDeg);
  delay(600);
}

void loop() {
  motor.write(angleDeg);
  delay(70);
  digitalWrite(TRIG, LOW);
  delayMicroseconds(3);
  digitalWrite(TRIG, HIGH);
  delayMicroseconds(10);
  digitalWrite(TRIG, LOW);
  unsigned long us = pulseIn(ECHO, HIGH, 15000UL);
  int cm = (us + 29) / 58;
  Serial.print(angleDeg);
  Serial.print(',');
  Serial.println(cm >= 2 && cm <= 200 ? cm : -1);
  if (angleDeg == 165) stepDeg = -2;
  if (angleDeg == 15) stepDeg = 2;
  angleDeg += stepDeg;
}
