#include <LiquidCrystal.h>

String message = "hello world, how are you today?";
LiquidCrystal lcd_1(12, 11, 5, 4, 3, 2);

void setup()
{
  //LCD screen size (width x height)
  lcd_1.begin(16, 2);

  // Print a message to the screen.
  lcd_1.setCursor(0, 0);
  lcd_1.print(message);
  delay(500);
}

void loop()
{
  for(int i=0; i<message.length(); i++){
  	delay(250);
    lcd_1.scrollDisplayLeft();

  }
}
