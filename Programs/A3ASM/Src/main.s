;************************************************
;* Beginn der globalen Daten *
;************************************************
                   AREA MyData, DATA, align = 2
Base
VariableA          DCW 0x1234
VariableB          DCW 0x4711

VariableC          DCD  0

MeinHalbwortFeld   DCW 0x22 , 0x3e , -52, 78 , 0x27 , 0x45

MeinWortFeld       DCD 0x12345678 , 0x9dca5986
                   DCD -872415232 , 1308622848
                   DCD 0x27000000
                   DCD 0x45000000

MeinTextFeld       DCB "ABab0123",0

                   EXPORT VariableA
                   EXPORT VariableB
                   EXPORT VariableC
                   EXPORT MeinHalbwortFeld
                   EXPORT MeinWortFeld
                   EXPORT MeinTextFeld

;***********************************************
;* Beginn des Programms *
;************************************************
    AREA |.text|, CODE, READONLY, ALIGN = 3
; ----- S t a r t des Hauptprogramms -----
                EXPORT main
                EXTERN initITSboard
main            PROC
                bl    initITSboard                 ; HW Initialisieren

; Laden von Konstanten in Register
                mov   r0,#0x12                      ; Anw-01: Legt Wert in r0.
                mov   r1,#-128                      ; Anw-02: Legt nächsten Wert in r1.
                ldr   r2,=0x12345678                ; Anw-03: Lädt Wert 0x12345678 in r2.

; Zugriff auf Variable
                ldr   r0,=VariableA                 ; Anw-04: Lädt Startadresse von VariableA in r0.
                ldrh  r1,[r0]                       ; Anw-05: Legt Halfword von r0 in r1 ab.
                ldr   r2,[r0]                       ; Anw-06: Legt ganzes Wort ab Adresse in r0 in r2 ab.
                str   r2,[r0,#VariableC-VariableA]  ; Anw-07: Speichert Wort aus r2 an Speicheradresse von VariableC.

; Zugriff auf Felder (Speicherzellen)
                ldr   r0,=MeinHalbwortFeld          ; Anw-08: Lädt Adresse von MeinHalbwortFeld in r0.
                ldrh  r1,[r0]                       ; Anw-09: Lädt erstes Element von Adresse r0 in r1.
                ldrh  r2,[r0,#2]                    ; Anw-10: Lädt zweites Element von Adresse r0 in r2.
                mov   r3,#10                        ; Anw-11: Legt Wert 10 in r3.
                ldrh  r4,[r0,r3]                    ; Anw-12: Lädt 5. Element von Adresse r0 in r4.

                ldrh  r5,[r0,#2]!                   ; Anw-13: Erhöht Adresse r0 dauerhaft um 2 Byte und lädt das Element in r5.
                ldrh  r6,[r0,#2]!                   ; Anw-14: Erhöht erneut und lädt nächstes Element in r6.
                strh  r6,[r0,#2]!                   ; Anw-15: Erhöht erneut Adresse in r0 und überschreibt Wert an der Stelle mit Wert in r6.

; Addition und Subtraktion von unsigned / signed Integer-Werten
                ldr  r0,=MeinWortFeld               ; Anw-16: Lädt Startadresse von MeinWortFeld in r0.
                ldr  r1,[r0]                        ; Anw-17: Lädt erstes Wort an der Adresse von r0 in r1.
                ldr  r2,[r0,#4]                     ; Anw-18: Lädt zweites Wort in r2.
                adds r3,r1,r2                       ; Anw-19: Addiert r1 und r2; legt Ergebnis in r3.

                ldr  r4,[r0,#8]                     ; Anw-20: Lädt drittes Wort in r4.
                ldr  r5,[r0,#12]                    ; Anw-21: Lädt viertes Wort in r5.
                subs r6,r4,r5                       ; Anw-22: subtrahiert r4 - r5; legt Ergebnis in r6.

                ldr  r7,[r0,#16]                    ; Anw-23: Lädt das fünfte Wort in r7.
                ldr  r8,[r0,#20]                    ; Anw-24: Lädt das sechste Wort in r8.
                subs r9,r7,r8                       ; Anw-25: subtrahiert r7 - r8; legt Ergebnis in r9.

forever         b   forever                         ; Anw-26: Loop
                ENDP
                END