#define redPin 13
#define bluePin 11
#define greenPin 10
#define buttonPin 7

bool lastState = LOW;
bool currentState = LOW;
bool color = 0 ; //0 = yellow 1 = purple

void setup()
{
  pinMode(buttonPin, INPUT);
  pinMode(redPin, OUTPUT);
  pinMode(greenPin, OUTPUT);
  pinMode(bluePin, OUTPUT);
  Serial.begin(9600);
  Serial.println("HELLO WORLD");
}

void loop()
{
  currentState = digitalRead(buttonPin);
  Serial.println(currentState);
  Serial.print(lastState);
  if(currentState != lastState){
    if(currentState == HIGH){
      color =! color;
      if(color == 0){
        analogWrite(redPin, 255);
        analogWrite(greenPin, 255);
        analogWrite(bluePin, 0);
    	}
   		else{
        analogWrite(redPin, 168);
        analogWrite(greenPin, 0);
        analogWrite(bluePin, 255);
      	} 	
    }
    lastState = currentState;
  }
}
