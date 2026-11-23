;******************** (C) COPYRIGHT HAW-Hamburg ********************************
;* File Name          : main.s
;* Author             : Silke Behn	
;* Version            : V1.0
;* Date               : 01.06.2021
;* Description        : This is a simple main.
;					  :
;					  : Replace this main with yours.
;
;*******************************************************************************
    EXTERN initITSboard
    EXTERN lcdPrintS            ;Display ausgabe
    EXTERN GUI_init
;	EXTERN TP_Init

;********************************************
; Data section, aligned on 4-byte boundery
;********************************************
	
	AREA MyData, DATA, align = 2
	
	    GLOBAL text
DEFAULT_BRIGHTNESS DCW  800
	
text	DCB	"Hallo liebes TI-Labor (asm-project)",0

;********************************************
; Code section, aligned on 8-byte boundery
;********************************************

	AREA |.text|, CODE, READONLY, ALIGN = 3

;--------------------------------------------
; main subroutine
;--------------------------------------------
	EXPORT main [CODE]
	
main	PROC
        BL initITSboard
		ldr r1, =DEFAULT_BRIGHTNESS
		ldrh r0, [r1]
		bl GUI_init
		mov r0, #0x00
;		bl TP_Init
		
		LDR	r0,=text
        BL  lcdPrintS

; Primzahlen von 2 bis 1000 mit dem Sieb des Eratosthenes
;
; sieb: 1001 Bytes, Index = Zahl, 1 = Primzahl, 0 = gestrichen
; primzahlen: 168 Halfwords
; anzahl: Zaehler fuer gespeicherte Primzahlen
;
; Deklaration und Initialisierung:
; - Alle Elemente im Sieb auf 1 setzen (Primzahl)
; - [0] und [1] auf 0 setzen (Keine Primzahlen)
;
; Sieb:
; - i laeuft von 2 bis 31 (i * i <= 1000)
; - wenn sieb[i] = 1, dann ist i eine Primzahl
; - Alle Vielfache von i ab i * i auf Null setzen, weiter in i Schritten
;
; Abspeichern:
; - i laeuft von 2 bis 1000
; - wenn sieb[i] noch 1 ist, dann i in primzahlen[anzahl] speichern
; - anzahl wird um 1 erhoeht
;
; Java Code wie gewuenscht im README.md

forever	b	forever		; nowhere to retun if main ends		
		ENDP
	
		ALIGN
       
		END