#include <Adafruit_CircuitPlayground.h>

int threshold = 1000;

void setup() {
  CircuitPlayground.begin();
  Serial.begin(9600);
}

void loop() {
  int pad3 = CircuitPlayground.readCap(3);
  int pad2 = CircuitPlayground.readCap(2);
  Serial.println(pad3);
  if (pad3 > threshold) {
    CircuitPlayground.playTone(262, 100);
  }
  if (pad2 > threshold) {
    CircuitPlayground.playTone(294, 100);
  }
}
