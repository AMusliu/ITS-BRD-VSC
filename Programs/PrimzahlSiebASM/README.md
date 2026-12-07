1. Analyse
- Alle Primzahlen zwischen 2 und 1000 finden
- Ansatz Vielfache der ersten Primzahlen nutzen und Streichen: Rest sind Primzahlen
- Gestrichene Zahlen überspringen
- Start bei i * i; letzte möglich nutzbare ist 31


2. Java-Code
public class PrimzahlSieb
{
    public void berechne()
    {
        byte[] sieb = new byte[1001];
        short[] primzahlen = new short[168];
        int anzahl = 0;
        int i;
        int j;

        // Teil 1: Initialisierung - erst alle auf 1, dann 0 und 1 auf 0
        for (i = 0; i <= 1000; i++) {
            sieb[i] = 1;
        }
        sieb[0] = 0;
        sieb[1] = 0;

        // Teil 2: Sieben
        for (i = 2; i * i <= 1000; i++) {
            if (sieb[i] == 1) {
                for (j = i * i; j <= 1000; j += i) {
                    sieb[j] = 0;
                }
            }
        }

        // Teil 3: Abspeichern
        for (i = 2; i <= 1000; i++) {
            if (sieb[i] == 1) {
                primzahlen[anzahl] = (short) i;
                anzahl++;
            }
        }

        // Ausgabe zum Testen
        for (i = 0; i < anzahl; i++) {
            System.out.println(primzahlen[i]);
        }
        System.out.println("Anzahl: " + anzahl);
    }
}

3. Felder und Typen
sieb: 1001 Elemente vom Typ Byte
    - Index = Zahl, Wert = 1 (Primzahl) oder 0 (gestrichen)
    - Byte reicht, da nur ja/nein gespeichert  wird
    - 1001, da Index 0 bis 1000
primzahlen: 168 Elemente vom Typ Halfword
    - enthält die Primzahlen selbst (2 … 997)
    - Halfword, da 997 nicht in ein Byte passt (max. 255)
    - 168, da es so viele Primzahlen bis 1000 gibt


4. Graphische Darstellung

sieb:
    
Adresse       Inhalt
sieb + 0      0     (0 ist keine Primzahl)
sieb + 1      0     (1 ist keine Primzahl)
sieb + 2      1     (Primzahl)
sieb + 3      1     (Primzahl)
sieb + 4      0     (gestrichen)
...
sieb + 1000   0     (gestrichen)

primzahlen:
Adresse            Inhalt
primzahlen + 0     2
primzahlen + 2     3
primzahlen + 4     5
...
primzahlen + 334   997

5. Assembler Code (Sieb)

- Sieb wird im Datenbereich mit "sieb SPACE 1001" angelegt (1001 Bytes)
- Zugriff mit STRB/LDRB auf Adresse sieb + i
- Register: r4 = i, r10 = j, r5 = Adresse sieb, r6 = 1, r7 = 0, r9 = sieb[i]

Schleifen und Labels:
- for_01: Initialisierung, i von 0 bis 1000
- for_02: äußere Schleife, i von 2 bis 31
- if_01: prüft, ob sieb[i] = 1 ist
- for_03: innere Schleife, streicht Vielfache von i
- Aufbau: for (Start) -> until (Test) -> do (Rumpf) -> step (erhöhen) -> enddo (Ende)

Vergleich und Sprünge:
- CMP vergleicht zwei Werte
- BGT: raus aus der Schleife, wenn Laufvariable größer als Endwert
- BNE: if überspringen, wenn sieb[i] nicht 1 ist
- B: zurück zum Test der Schleife

6. Abspeichern (Aufgabe 6)
- Feld primzahlen: "primzahlen SPACE 336" (168 Halfwords, 2 Bytes pro Primzahl)
- "ALIGN 2" davor, da sieb 1001 Bytes (ungerade) belegt und Halfwords
  auf einer geraden Adresse liegen sollen
- r8 = anzahl, r11 = Zeigt auf den nächsten freien Platz in primzahlen

Schleife und Labels:
- for_04: i von 2 bis 1000
- if_02: prüft, ob sieb[i] = 1 ist
- then_02: i mit STRH an Adresse r11 speichern, r11 um 2 erhöhen, anzahl um 1 erhöhen