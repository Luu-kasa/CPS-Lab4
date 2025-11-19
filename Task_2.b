#define FAN_PIN 9       // PWM pin connected to transistor base
#define POT_PIN A0      // Trimmer pin

void setup() {
    pinMode(FAN_PIN, OUTPUT);           // fan as output
    pinMode(POT_PIN, INPUT);           //trimmer as input
}

void loop() {                                      // Read potentiometer
    int potValue = analogRead(POT_PIN);            // 0 - 1023
    int pwmValue = map(potValue, 0, 1023, 0, 255); // 0 - 255

    analogWrite(FAN_PIN, pwmValue);                 // fan as PWM signal

    unsigned long startTime = millis();
    while (millis() - startTime < 5000) {
        potValue = analogRead(POT_PIN);             //Update the PWM value for 5 seconds.
        pwmValue = map(potValue, 0, 1023, 0, 255);
        analogWrite(FAN_PIN, pwmValue);
    }

    analogWrite(FAN_PIN, 0);                        //Turn the fan off
    delay(10000);                                   //10s delay
}
