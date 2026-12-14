# Arduino Ultrasonic Radar

A servo sweeps an ultrasonic sensor through 150°. A Processing desktop sketch plots distance readings on a semicircular display. This is a sonar-style visualization using sound, not radio waves.

**Status** · AI-assisted reconstruction for a portfolio. Hardware validation pending. Demo data is synthetic.

## Try the display first

1. Open `DisplayRadar/DisplayRadar.pde` in Processing 4 (Java mode).
2. Leave `DEMO = true` and press Run.
3. Look for a green sweep and orange samples near 55° and 123°. Samples expire after six seconds. The scale runs to 200 cm.

## Connect the prototype

Assumed parts: Arduino Uno R3 (5 V), HC-SR04, SG90, regulated external 5 V servo supply, jumper wires and USB cable. Disconnect power before wiring.

| Component | Connection |
|---|---|
| HC-SR04 VCC / GND | Uno 5V / GND |
| HC-SR04 TRIG / ECHO | D7 / D8 |
| Servo signal | D9 |
| Servo power / ground | External 5 V / external GND |
| External GND | Uno GND |

Power the Uno over USB. Keep the external positive rail separate from the Uno 5V pin. Check servo travel and cable clearance before mounting the sensor.

## Run with live data

1. Open `Scanner/Scanner.ino` in Arduino IDE. Install the Arduino Servo library if needed. Select the Uno and its port, then upload.
2. Check Serial Monitor at 9600 baud. Each line is angle in degrees and distance in centimeters, e.g. `55,84`. A distance of -1 indicates a timeout or a reading outside 2–200 cm.
3. Close Serial Monitor. In Processing set `DEMO = false` and change `PORT` to the same port shown in Arduino IDE. Run again.
4. Hold a flat target about 50 cm in front of the sensor. Compare the display with a ruler, then move the target farther away. Record actual results before claiming accuracy.

The servo moves in 2° increments from 15° to 165° and back. The display uses commanded angles, not measured servo position. Soft or angled surfaces can produce missing echoes. If data stops for two seconds, the display hides stale readings.
