// Lesson 3 - Press Play
#include <Adafruit_CircuitPlayground.h>

void setup() {
  CircuitPlayground.begin();
}

void loop() {
  if (CircuitPlayground.leftButton()) {      // is the left button down?
    CircuitPlayground.redLED(true);
    CircuitPlayground.playTone(659, 300);    // ding
    CircuitPlayground.playTone(523, 500);    // dong
  } else {
    CircuitPlayground.redLED(false);
  }

  if (CircuitPlayground.rightButton()) {     // is the right button down?
    CircuitPlayground.playTone(440, 2000);   // one long note
  }
}
