// Lesson 2, Day 2 - The Board Can See
#include <Adafruit_CircuitPlayground.h>

void setup() {
  CircuitPlayground.begin();
  CircuitPlayground.setBrightness(255);
}

void loop() {
  CircuitPlayground.clearPixels();                   // all ten pixels off
  uint8_t red, green, blue;                          // three empty boxes
  CircuitPlayground.senseColor(red, green, blue);    // look, and fill them in
  red = CircuitPlayground.gamma8(red);               // even out the brightness
  green = CircuitPlayground.gamma8(green);
  blue = CircuitPlayground.gamma8(blue);
  CircuitPlayground.setPixelColor(6, red, green, blue);   // show it across the ring
  delay(1000);                                       // keep it lit for a second
}
