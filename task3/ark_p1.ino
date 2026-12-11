const int POT_PIN = A0;
const int PWM_PIN = 9;                  // an Uno PWM pin

int targetDuty  = 0;                    // what the pot asks for (0-255)
int currentDuty = 0;                    // what is actually applied
unsigned long lastStep = 0;
const unsigned long STEP_MS = 10;       // ramp rate: 1 step per 10 ms

void setup() {
  pinMode(PWM_PIN, OUTPUT);
  Serial.begin(9600);
}

void loop() {
  targetDuty = map(analogRead(POT_PIN), 0, 1023, 0, 255);

  // soft start / soft stop: move 1 step toward the target every STEP_MS
  if (millis() - lastStep >= STEP_MS) {
    lastStep = millis();
    if (currentDuty < targetDuty)      currentDuty++;
    else if (currentDuty > targetDuty) currentDuty--;
    analogWrite(PWM_PIN, currentDuty);
  }


  //       about 5 times per second, using the same millis() pattern
  Serial.print("The Duty Cycle is:");
  Serial.print(currentDuty*100/255);
  Serial.println(" %");
}