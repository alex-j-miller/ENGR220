/*
* Engr220L - Lab 11
* Date: 11/28/2022
* Author: ajm94
*/

#include "altera_up_avalon_character_lcd.h"

int main() 
{
	alt_up_character_lcd_dev * char_lcd_dev;
	
	char_lcd_dev = alt_up_character_lcd_open_dev ("/dev/LCD"); // open the character lcd port
	
	alt_up_character_lcd_init(char_lcd_dev); // initialize
	alt_up_character_lcd_string(char_lcd_dev, "   Hello, I am  "); // write on first row
	
	alt_up_character_lcd_set_cursor_pos(char_lcd_dev, 0, 1); //move to second row
	alt_up_character_lcd_string(char_lcd_dev, "      ALEX      "); // write on bottom row
}