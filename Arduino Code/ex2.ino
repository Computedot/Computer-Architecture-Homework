#define redPin 11
#define greenPin 9
#define bluePin 8


void setup()
{
  Serial.begin(9600);
  Serial.println("HELLO WORLD");
  pinMode(LED_BUILTIN, OUTPUT);
}

void loop()
{
  if(Serial.available()>0){
  	String colorInput = Serial.readString();
  
    if(colorInput == "yellow"){
      analogWrite(redPin, 255);
      analogWrite(greenPin, 255);
      analogWrite(bluePin, 0);
    }
    else if(colorInput == "purple"){
      analogWrite(redPin, 168);
      analogWrite(greenPin, 0);
      analogWrite(bluePin, 255);
    }
    else{
      analogWrite(redPin, 255);
      analogWrite(greenPin, 0);
      analogWrite(bluePin, 0);  
      Serial.println("Error");
    }
  }
}
