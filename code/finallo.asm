
_main:

;finallo.c,24 :: 		void main() {
;finallo.c,25 :: 		TRISB = 0x00;                        //port(B)is output
	CLRF       TRISB+0
;finallo.c,26 :: 		TRISA = 0xFF;                       //port(A) is input
	MOVLW      255
	MOVWF      TRISA+0
;finallo.c,27 :: 		TRISD = 0x00;
	CLRF       TRISD+0
;finallo.c,28 :: 		TRISC = 0xFF;
	MOVLW      255
	MOVWF      TRISC+0
;finallo.c,29 :: 		PORTD = 0x00;
	CLRF       PORTD+0
;finallo.c,30 :: 		Lcd_Init();
	CALL       _Lcd_Init+0
;finallo.c,31 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;finallo.c,32 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;finallo.c,34 :: 		Lcd_Out(1, 3, "System --> ON");
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      3
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr1_finallo+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;finallo.c,35 :: 		Lcd_Out(2, 4, " --> Run");
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      4
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr2_finallo+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;finallo.c,36 :: 		delay_ms(800);                   // print system on and run
	MOVLW      9
	MOVWF      R11+0
	MOVLW      30
	MOVWF      R12+0
	MOVLW      228
	MOVWF      R13+0
L_main0:
	DECFSZ     R13+0, 1
	GOTO       L_main0
	DECFSZ     R12+0, 1
	GOTO       L_main0
	DECFSZ     R11+0, 1
	GOTO       L_main0
	NOP
;finallo.c,38 :: 		Lcd_Out(1, 3, "Programmed by");
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      3
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr3_finallo+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;finallo.c,39 :: 		Lcd_Out(2, 4, ">> Youssef Raad & Karim Ehab <<");
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      4
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr4_finallo+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;finallo.c,40 :: 		delay_ms(800);
	MOVLW      9
	MOVWF      R11+0
	MOVLW      30
	MOVWF      R12+0
	MOVLW      228
	MOVWF      R13+0
L_main1:
	DECFSZ     R13+0, 1
	GOTO       L_main1
	DECFSZ     R12+0, 1
	GOTO       L_main1
	DECFSZ     R11+0, 1
	GOTO       L_main1
	NOP
;finallo.c,42 :: 		Lcd_Cmd(_LCD_CLEAR);
	MOVLW      1
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;finallo.c,43 :: 		Lcd_Cmd(_LCD_CURSOR_OFF);
	MOVLW      12
	MOVWF      FARG_Lcd_Cmd_out_char+0
	CALL       _Lcd_Cmd+0
;finallo.c,45 :: 		while (1) {                                 //Start of Loob
L_main2:
;finallo.c,46 :: 		temperature = ADC_Read(0);
	CLRF       FARG_ADC_Read_channel+0
	CALL       _ADC_Read+0
	CALL       _word2double+0
	MOVF       R0+0, 0
	MOVWF      _temperature+0
	MOVF       R0+1, 0
	MOVWF      _temperature+1
	MOVF       R0+2, 0
	MOVWF      _temperature+2
	MOVF       R0+3, 0
	MOVWF      _temperature+3
;finallo.c,47 :: 		DisplayTemp = (temperature * 50.0 * 10.0) / 1023.0;     //This Eqution Convert to percentage value= temp*50*10/1023
	MOVLW      0
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVLW      72
	MOVWF      R4+2
	MOVLW      132
	MOVWF      R4+3
	CALL       _Mul_32x32_FP+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVLW      32
	MOVWF      R4+2
	MOVLW      130
	MOVWF      R4+3
	CALL       _Mul_32x32_FP+0
	MOVLW      0
	MOVWF      R4+0
	MOVLW      192
	MOVWF      R4+1
	MOVLW      127
	MOVWF      R4+2
	MOVLW      136
	MOVWF      R4+3
	CALL       _Div_32x32_FP+0
	MOVF       R0+0, 0
	MOVWF      _DisplayTemp+0
	MOVF       R0+1, 0
	MOVWF      _DisplayTemp+1
	MOVF       R0+2, 0
	MOVWF      _DisplayTemp+2
	MOVF       R0+3, 0
	MOVWF      _DisplayTemp+3
;finallo.c,49 :: 		ButtonInputRC7 = RC7_bit;
	MOVLW      0
	BTFSC      RC7_bit+0, BitPos(RC7_bit+0)
	MOVLW      1
	MOVWF      _ButtonInputRC7+0
	CLRF       _ButtonInputRC7+1
;finallo.c,50 :: 		ButtonInputRC6 = RC6_bit;
	MOVLW      0
	BTFSC      RC6_bit+0, BitPos(RC6_bit+0)
	MOVLW      1
	MOVWF      _ButtonInputRC6+0
	CLRF       _ButtonInputRC6+1
;finallo.c,51 :: 		ButtonInputRC5 = RC5_bit;
	MOVLW      0
	BTFSC      RC5_bit+0, BitPos(RC5_bit+0)
	MOVLW      1
	MOVWF      _ButtonInputRC5+0
	CLRF       _ButtonInputRC5+1
;finallo.c,52 :: 		ButtonInputRC0 = RC0_bit;
	MOVLW      0
	BTFSC      RC0_bit+0, BitPos(RC0_bit+0)
	MOVLW      1
	MOVWF      _ButtonInputRC0+0
	CLRF       _ButtonInputRC0+1
;finallo.c,53 :: 		floattostr(DisplayTemp, temp);
	MOVF       R0+0, 0
	MOVWF      FARG_FloatToStr_fnum+0
	MOVF       R0+1, 0
	MOVWF      FARG_FloatToStr_fnum+1
	MOVF       R0+2, 0
	MOVWF      FARG_FloatToStr_fnum+2
	MOVF       R0+3, 0
	MOVWF      FARG_FloatToStr_fnum+3
	MOVLW      _temp+0
	MOVWF      FARG_FloatToStr_str+0
	CALL       _FloatToStr+0
;finallo.c,55 :: 		Lcd_Out(1, 1, "Temp:");
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr5_finallo+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;finallo.c,56 :: 		Lcd_Out(1, 7, Rtrim(temp));
	MOVLW      _temp+0
	MOVWF      FARG_Rtrim_string+0
	CALL       _Rtrim+0
	MOVF       R0+0, 0
	MOVWF      FARG_Lcd_Out_text+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      7
	MOVWF      FARG_Lcd_Out_column+0
	CALL       _Lcd_Out+0
;finallo.c,57 :: 		Lcd_chr(3, 7, ButtonInputRC0 ? '1' : '0');
	MOVLW      3
	MOVWF      FARG_Lcd_Chr_row+0
	MOVLW      7
	MOVWF      FARG_Lcd_Chr_column+0
	MOVF       _ButtonInputRC0+0, 0
	IORWF      _ButtonInputRC0+1, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main4
	MOVLW      49
	MOVWF      ?FLOC___mainT11+0
	GOTO       L_main5
L_main4:
	MOVLW      48
	MOVWF      ?FLOC___mainT11+0
L_main5:
	MOVF       ?FLOC___mainT11+0, 0
	MOVWF      FARG_Lcd_Chr_out_char+0
	CALL       _Lcd_Chr+0
;finallo.c,58 :: 		Lcd_chr(2, 7, ButtonInputRC5 ? '1' : '0');
	MOVLW      2
	MOVWF      FARG_Lcd_Chr_row+0
	MOVLW      7
	MOVWF      FARG_Lcd_Chr_column+0
	MOVF       _ButtonInputRC5+0, 0
	IORWF      _ButtonInputRC5+1, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main6
	MOVLW      49
	MOVWF      ?FLOC___mainT12+0
	GOTO       L_main7
L_main6:
	MOVLW      48
	MOVWF      ?FLOC___mainT12+0
L_main7:
	MOVF       ?FLOC___mainT12+0, 0
	MOVWF      FARG_Lcd_Chr_out_char+0
	CALL       _Lcd_Chr+0
;finallo.c,60 :: 		if (ButtonInputRC0 == 1) {         //RC0 is pressed
	MOVLW      0
	XORWF      _ButtonInputRC0+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main27
	MOVLW      1
	XORWF      _ButtonInputRC0+0, 0
L__main27:
	BTFSS      STATUS+0, 2
	GOTO       L_main8
;finallo.c,61 :: 		PORTD.B7 = 1;
	BSF        PORTD+0, 7
;finallo.c,62 :: 		PORTD.B0 = 1;
	BSF        PORTD+0, 0
;finallo.c,63 :: 		delay_ms(100);                     //Delay Rate
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main9:
	DECFSZ     R13+0, 1
	GOTO       L_main9
	DECFSZ     R12+0, 1
	GOTO       L_main9
	DECFSZ     R11+0, 1
	GOTO       L_main9
	NOP
;finallo.c,64 :: 		} else {
	GOTO       L_main10
L_main8:
;finallo.c,65 :: 		if (ButtonInputRC7 == 1) {
	MOVLW      0
	XORWF      _ButtonInputRC7+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main28
	MOVLW      1
	XORWF      _ButtonInputRC7+0, 0
L__main28:
	BTFSS      STATUS+0, 2
	GOTO       L_main11
;finallo.c,66 :: 		Lcd_Out(2, 1, "Temp. HIGH!!");
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr6_finallo+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;finallo.c,67 :: 		delay_ms(100);
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main12:
	DECFSZ     R13+0, 1
	GOTO       L_main12
	DECFSZ     R12+0, 1
	GOTO       L_main12
	DECFSZ     R11+0, 1
	GOTO       L_main12
	NOP
;finallo.c,69 :: 		if (DisplayTemp > 60.0 && (ButtonInputRC5 == 1 || ButtonInputRC6 == 1)) {
	MOVF       _DisplayTemp+0, 0
	MOVWF      R4+0
	MOVF       _DisplayTemp+1, 0
	MOVWF      R4+1
	MOVF       _DisplayTemp+2, 0
	MOVWF      R4+2
	MOVF       _DisplayTemp+3, 0
	MOVWF      R4+3
	MOVLW      0
	MOVWF      R0+0
	MOVLW      0
	MOVWF      R0+1
	MOVLW      112
	MOVWF      R0+2
	MOVLW      132
	MOVWF      R0+3
	CALL       _Compare_Double+0
	MOVLW      1
	BTFSC      STATUS+0, 0
	MOVLW      0
	MOVWF      R0+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main17
	MOVLW      0
	XORWF      _ButtonInputRC5+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main29
	MOVLW      1
	XORWF      _ButtonInputRC5+0, 0
L__main29:
	BTFSC      STATUS+0, 2
	GOTO       L__main25
	MOVLW      0
	XORWF      _ButtonInputRC6+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main30
	MOVLW      1
	XORWF      _ButtonInputRC6+0, 0
L__main30:
	BTFSC      STATUS+0, 2
	GOTO       L__main25
	GOTO       L_main17
L__main25:
L__main24:
;finallo.c,70 :: 		PORTD.B7 = 1;
	BSF        PORTD+0, 7
;finallo.c,71 :: 		PORTD.B0 = 1;
	BSF        PORTD+0, 0
;finallo.c,72 :: 		delay_ms(100);
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main18:
	DECFSZ     R13+0, 1
	GOTO       L_main18
	DECFSZ     R12+0, 1
	GOTO       L_main18
	DECFSZ     R11+0, 1
	GOTO       L_main18
	NOP
;finallo.c,73 :: 		} else {
	GOTO       L_main19
L_main17:
;finallo.c,74 :: 		PORTD.B7 = 0;                              // close outputs
	BCF        PORTD+0, 7
;finallo.c,75 :: 		PORTD.B0 = 0;
	BCF        PORTD+0, 0
;finallo.c,76 :: 		delay_ms(200);
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main20:
	DECFSZ     R13+0, 1
	GOTO       L_main20
	DECFSZ     R12+0, 1
	GOTO       L_main20
	DECFSZ     R11+0, 1
	GOTO       L_main20
;finallo.c,77 :: 		}
L_main19:
;finallo.c,78 :: 		} else {
	GOTO       L_main21
L_main11:
;finallo.c,79 :: 		PORTD.B7 = 0;
	BCF        PORTD+0, 7
;finallo.c,80 :: 		PORTD.B0 = 0;
	BCF        PORTD+0, 0
;finallo.c,81 :: 		Lcd_Out(2, 1, "In Active!!");
	MOVLW      2
	MOVWF      FARG_Lcd_Out_row+0
	MOVLW      1
	MOVWF      FARG_Lcd_Out_column+0
	MOVLW      ?lstr7_finallo+0
	MOVWF      FARG_Lcd_Out_text+0
	CALL       _Lcd_Out+0
;finallo.c,82 :: 		delay_ms(200);
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main22:
	DECFSZ     R13+0, 1
	GOTO       L_main22
	DECFSZ     R12+0, 1
	GOTO       L_main22
	DECFSZ     R11+0, 1
	GOTO       L_main22
;finallo.c,83 :: 		}
L_main21:
;finallo.c,84 :: 		}
L_main10:
;finallo.c,86 :: 		delay_ms(100);
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main23:
	DECFSZ     R13+0, 1
	GOTO       L_main23
	DECFSZ     R12+0, 1
	GOTO       L_main23
	DECFSZ     R11+0, 1
	GOTO       L_main23
	NOP
;finallo.c,87 :: 		}
	GOTO       L_main2
;finallo.c,88 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
