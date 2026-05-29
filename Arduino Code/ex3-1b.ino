#define redPin 12
#define greenPin 10
#define bluePin 9
#define buttonPin 2

bool color = 0;

void setup()
{
  pinMode(LED_BUILTIN, OUTPUT);
  pinMode(redPin, OUTPUT);
  pinMode(greenPin, OUTPUT);
  pinMode(bluePin, OUTPUT);
  pinMode(buttonPin, INPUT);
  attachInterrupt(digitalPinToInterrupt(buttonPin), changeColor, RISING);
  writeYellow(); 
}

void loop()
{
  
}

void changeColor(){
  if(color==0){
    writeBlue();
    color = 1;
  }
  else{
    writeYellow();
    color = 0;
  }
}
      

void writeYellow(){
  analogWrite(redPin, 255);
  analogWrite(bluePin, 0);
  analogWrite(greenPin, 255);
}

void writeBlue(){
  analogWrite(redPin, 0);
  analogWrite(bluePin, 255);
  analogWrite(greenPin, 255);
}
