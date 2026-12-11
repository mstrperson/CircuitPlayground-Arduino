// Lesson 2 - Color Is Weird
#include <Adafruit_CircuitPlayground.h>

void setup() {
  CircuitPlayground.begin();
  CircuitPlayground.setBrightness(255);                // all the way up:  use a diffuser
  CircuitPlayground.setPixelColor(0, 255, 80, 80);     // Chapter 1's blob
  CircuitPlayground.setPixelColor(1, 255, 255, 0);     // yellow
  CircuitPlayground.setPixelColor(2, 150, 75, 0);      // brown?
  CircuitPlayground.setPixelColor(3, 128, 128, 128);   // grey?
  CircuitPlayground.setPixelColor(4, 10, 10, 10);      // a very dark grey
}

void loop() {
}
