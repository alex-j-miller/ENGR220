/*
* Engr220L - Lab 12
* Date: <TODO>
* Author: Alex 
*
* Allows interaction with the LCD screen from Putty
* 
*/

// include for LCD device from the BSP
/* TODO */
#include "altera_up_avalon_character_lcd.h"
// include for UART device from the BSP
/* TODO */
#include "altera_up_avalon_rs232.h"

int main( void )
{
    // open the LCD device
    /* TODO */
	char_lcd_dev = alt_up_character_lcd_open_dev ("/dev/LCD");
    
    // open the UART device
    /* TODO */
    alt_up_rs232_dev* alt_up_rs232_open_dev(const char *name)

    // if either device failed to open... return -1
    /* TODO */
    if ( char_lcd_dev == NULL) return -1;
	
    // initialize the LCD device
    /* TODO */
    alt_up_character_lcd_init (char_lcd_dev);
    // declare working variables (partiy & character)
    /* TODO */
	
    
    // loop infinitely...
	while (true) 
	{
		//   read UART device
		//   if read was success...
		if (alt_up_rs232_read_data(alt_up_rs232_dev*rs232, alt_u8 *data, alt_u8 *parity_error) == 0) 
		{
		//     write character to LCD
		 alt_up_rs232_write_data(alt_up_rs232_dev*rs232, alt_u8 data)
		 
		//     echo reversed-case character to Putty
		}
	}
    /* TODO */
    
    // Return Success
    return 0;
}
