sbit LCD_RS at RB0_bit;               //Lcd Pin Mapping
sbit LCD_EN at RB1_bit;
sbit LCD_D4 at RB2_bit;
sbit LCD_D5 at RB3_bit;
sbit LCD_D6 at RB4_bit;
sbit LCD_D7 at RB5_bit;

sbit LCD_RS_Direction at TRISB0_bit;
sbit LCD_EN_Direction at TRISB1_bit;
sbit LCD_D4_Direction at TRISB2_bit;
sbit LCD_D5_Direction at TRISB3_bit;
sbit LCD_D6_Direction at TRISB4_bit;
sbit LCD_D7_Direction at TRISB5_bit;

float temperature;
float DisplayTemp;
char temp[7];

int ButtonInputRC7;
int ButtonInputRC6;
int ButtonInputRC5;
int ButtonInputRC0;

void main() {
    TRISB = 0x00;                        //port(B)is output
    TRISA = 0xFF;                       //port(A) is input
    TRISD = 0x00;
    TRISC = 0xFF;
    PORTD = 0x00;
    Lcd_Init();
    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);

    Lcd_Out(1, 3, "System --> ON");
    Lcd_Out(2, 4, " --> Run");
    delay_ms(800);                   // print system on and run

    Lcd_Out(1, 3, "Programmed by");
    Lcd_Out(2, 4, ">> Youssef Raad & Karim Ehab <<");
    delay_ms(800);

    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);

    while (1) {                                 //Start of Loob
        temperature = ADC_Read(0);
        DisplayTemp = (temperature * 50.0 * 10.0) / 1023.0;     
        //This Eqution Convert to percentage value= temp*50*10/1023

        ButtonInputRC7 = RC7_bit;
        ButtonInputRC6 = RC6_bit;
        ButtonInputRC5 = RC5_bit;
        ButtonInputRC0 = RC0_bit;
        floattostr(DisplayTemp, temp);

        Lcd_Out(1, 1, "Temp:");
        Lcd_Out(1, 7, Rtrim(temp));
        Lcd_chr(3, 7, ButtonInputRC0 ? '1' : '0');
        Lcd_chr(2, 7, ButtonInputRC5 ? '1' : '0');

        if (ButtonInputRC0 == 1) {         //RC0 is pressed
            PORTD.B7 = 1;
            PORTD.B0 = 1;
            delay_ms(100);                     //Delay Rate
        } else {
            if (ButtonInputRC7 == 1) {
                Lcd_Out(2, 1, "Temp. HIGH!!");
                delay_ms(100);

                if (DisplayTemp > 60.0 && (ButtonInputRC5 == 1 || ButtonInputRC6 == 1)) {
                    PORTD.B7 = 1;
                    PORTD.B0 = 1;
                    delay_ms(100);
                } else {
                    PORTD.B7 = 0;                              // close outputs
                    PORTD.B0 = 0;
                    delay_ms(200);
                }
            } else {
                PORTD.B7 = 0;
                PORTD.B0 = 0;
                Lcd_Out(2, 1, "In Active!!");
                delay_ms(200);
            }
        }

        delay_ms(100);
    }
}