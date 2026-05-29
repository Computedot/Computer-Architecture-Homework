//STYLIANOS CHRISTOS STEFANIS - 2024119

#define led 9
#define button 2

int currentProgram = 0;

void setup(){
  Serial.begin(9600);
  Serial.println("Hello World");
  Serial.println("Program " + String(currentProgram));
  pinMode(button, INPUT);
  pinMode(led, OUTPUT);
  attachInterrupt(digitalPinToInterrupt(button), changeProgram, RISING);
}

void loop(){
  if(currentProgram == 0)
    digitalWrite(led, LOW);
  else if(currentProgram == 1){
    digitalWrite(led, HIGH);
  }
  else if(currentProgram == 2){
    for(int i=0; i<512; i++){
      analogWrite(led, i);
    }
    for(int i=512; i>0; i--){
      analogWrite(led, i);
    }
  }
  else if(currentProgram == 3){
    digitalWrite(led, HIGH);
    delay(350);
    digitalWrite(led, LOW);
    delay(350);
  }
}

void changeProgram(){
  currentProgram = (currentProgram+1) % 4;
  Serial.println("Program " + String(currentProgram));
}