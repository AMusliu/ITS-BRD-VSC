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

sieb	SPACE	1001		; 1001 Bytes, Index = Zahl, 1 = Primzahl, 0 = gestrichen
	ALIGN	2
primzahlen	SPACE	336		; 336 Bytes, 2 Bytes für jede Primzahl.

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
; Register: r4 = i, r10 = j, r5 = Adresse sieb, r6 = 1, r7 = 0, r9 = sieb[i]
; r8 = anzahl, r11 = Zeiger auf naechsten freien Platz in primzahlen

; Initialisierung: alle Elemente auf 1, danach sieb[0] und sieb[1] auf 0
		LDR   r5, =sieb       ; Startadresse des Siebs
		MOV   r6, #1          ; Wert 1 (Primzahl)

for_01
		MOV   r4, #0          ; i = 0
until_01
		CMP   r4, #1000
		BGT   enddo_01        ; raus, wenn i > 1000
do_01
		STRB  r6, [r5, r4]    ; sieb[i] = 1
step_01
		ADD   r4, r4, #1      ; i++
		B     until_01
enddo_01

		MOV   r7, #0          ; Wert 0 (keine Primzahl)
		STRB  r7, [r5, #0]    ; sieb[0] = 0
		STRB  r7, [r5, #1]    ; sieb[1] = 0

; Sieb: i laeuft von 2 bis 31 (31 * 31 = 961 <= 1000)
; ist sieb[i] = 1, werden die Vielfachen von i gestrichen (Start bei 2i)
for_02
		MOV   r4, #2          ; i = 2
until_02
		CMP   r4, #31
		BGT   enddo_02        ; raus, wenn i > 31
do_02
if_01
		LDRB  r9, [r5, r4]    ; r9 = sieb[i]
		CMP   r9, #1
		BNE   endif_01        ; i gestrichen: ueberspringen
then_01
for_03
		ADD   r10, r4, r4     ; j = 2i
until_03
		CMP   r10, #1000
		BGT   enddo_03        ; raus, wenn j > 1000
do_03
		STRB  r7, [r5, r10]   ; sieb[j] = 0
step_03
		ADD   r10, r10, r4    ; j = j + i
		B     until_03
enddo_03
endif_01
step_02
		ADD   r4, r4, #1      ; i++
		B     until_02
enddo_02

; Abspeichern
; jede Zahl mit sieb[i] = 1 als Halfword in primzahlen schreiben

		LDR   r11, =primzahlen ; Zeiger auf ersten freien Platz
		MOV   r8, #0          ; anzahl = 0

for_04
		MOV   r4, #2          ; i = 2
until_04
		CMP   r4, #1000
		BGT   enddo_04        ; raus, wenn i > 1000
do_04
if_02
		LDRB  r9, [r5, r4]    ; r9 = sieb[i]
		CMP   r9, #1
		BNE   endif_02        ; keine Primzahl: ueberspringen
then_02
		STRH  r4, [r11]       ; Primzahl i speichern
		ADD   r11, r11, #2    ; Zeiger auf naechsten Platz (2 Bytes weiter)
		ADD   r8, r8, #1      ; anzahl++
endif_02
step_04
		ADD   r4, r4, #1      ; i++
		B     until_04
enddo_04


forever	b	forever		; nowhere to retun if main ends		
		ENDP
	
		ALIGN
       
		END