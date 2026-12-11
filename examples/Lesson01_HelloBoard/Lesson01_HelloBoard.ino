// Lesson 1 - Hello, Board!
#include <Adafruit_CircuitPlayground.h>

void setup() {
  CircuitPlayground.begin();
}

void loop() {
  CircuitPlayground.redLED(true);    // turn the red LED on
  delay(500);                        // wait half a second
  CircuitPlayground.redLED(false);   // turn it off
  delay(500);                        // wait again
}
