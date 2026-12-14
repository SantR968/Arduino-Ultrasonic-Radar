import processing.serial.*;

final boolean DEMO = true;
final String PORT = "COM3";
Serial board;
int angleDeg = 15, cm = -1, stepDeg = 2, last = -5000;
int[] ranges = new int[181];
int[] seen = new int[181];
String status = "Waiting for serial data";

void setup() {
  size(960, 620);
  textFont(createFont("SansSerif", 16));
  if (!DEMO) {
    printArray(Serial.list());
    try {
      board = new Serial(this, PORT, 9600);
    } catch (Exception error) {
      status = "Cannot open " + PORT + " / check console";
      println(error);
    }
  }
}

void samplePoint(int a, int d) {
  if (a < 15 || a > 165 || (d != -1 && (d < 2 || d > 200))) return;
  angleDeg = a;
  ranges[a] = cm = d;
  seen[a] = last = millis();
}

void updateScan() {
  if (DEMO && millis() - last >= 70) {
    if (angleDeg >= 165) stepDeg = -2;
    if (angleDeg <= 15) stepDeg = 2;
    int a = angleDeg + stepDeg;
    int d = abs(a-55) < 12 ? 84 + abs(a-55) : abs(a-123) < 16 ? 145 : -1;
    samplePoint(a, d);
  }
  while (board != null && board.available() > 0) {
    String row = board.readStringUntil(10);
    if (row == null) break;
    String[] fields = split(trim(row), ',');
    if (fields.length != 2) continue;
    try {
      samplePoint(Integer.parseInt(fields[0]), Integer.parseInt(fields[1]));
    } catch (NumberFormatException ignored) { }
  }
}

void draw() {
  updateScan();
  background(8, 20, 31);
  fill(219, 239, 249);
  textSize(24);
  text("ULTRASONIC SCAN", 36, 44);
  textSize(16);
  fill(83, 225, 192);
  text(DEMO ? "DEMO / SIMULATED" : "SERIAL / " + PORT, 740, 42);
  boolean active = millis() - last < 2000;
  pushMatrix();
  translate(480, 520);
  noFill();
  stroke(41, 84, 98);
  for (int r = 100; r <= 400; r += 100) arc(0, 0, r*2, r*2, PI, TWO_PI);
  for (int a = 0; a <= 180; a += 30) {
    float t = radians(a);
    line(0, 0, 400*cos(t), -400*sin(t));
    fill(149, 182, 198);
    textAlign(CENTER);
    text(a + "°", 432*cos(t), -432*sin(t)+5);
  }
  textAlign(LEFT);
  for (int r = 100; r <= 400; r += 100) text(r/2 + " cm", 8, -r+20);
  if (active) {
    float t = radians(angleDeg);
    stroke(83, 225, 192);
    line(0, 0, 400*cos(t), -400*sin(t));
    noStroke();
    fill(255, 162, 91);
    for (int a = 15; a <= 165; a++) {
      int r = ranges[a]*2;
      if (r > 0 && millis()-seen[a] < 6000)
        circle(r*cos(radians(a)), -r*sin(radians(a)), 8);
    }
  }
  popMatrix();
  fill(219, 239, 249);
  textSize(20);
  text(active ? angleDeg + "°     /     " + (cm < 0 ? "No echo in range" : cm + " cm") : status, 36, 582);
}
