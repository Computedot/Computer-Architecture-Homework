#define redPin 13
#define bluePin 11
#define greenPin 10
#define buttonPin 7
#define sensorPin A0
#define period 3000

int currentMillis = 0;
int lastMillis = 0;
float voltage;
float temperature;
int reading;


void setup(){
  pinMode(buttonPin, INPUT);
  pinMode(redPin, OUTPUT);
  pinMode(greenPin, OUTPUT);
  pinMode(bluePin, OUTPUT);
  Serial.begin(9600);
  Serial.println("HELLO WORLD");
}

void loop(){
	currentMillis = millis();
  if(currentMillis >= lastMillis + period){
    lastMillis = currentMillis;
    
    //Calculate temperature
    float reading = analogRead(sensorPin);
    float voltage = (reading * 5.0) / 1024;
    float temp = (voltage - 0.5) * 100;
    Serial.println(temp);
    
    //Compare temperature
    if(temp>25.0){
      writeRed();
    }
    else if(temp<5.0){
      writeBlue();
    }
    else{
      writeGreen();
    }
  }
} 

void writeBlue(){
  analogWrite(redPin, 0);
  analogWrite(bluePin, 255);
  analogWrite(greenPin, 0);
}

void writeGreen(){
  analogWrite(redPin, 0);
  analogWrite(bluePin, 0);
  analogWrite(greenPin, 255);
}

void writeRed(){
  analogWrite(redPin, 255);
  analogWrite(bluePin, 0);
  analogWrite(greenPin, 0);
}
