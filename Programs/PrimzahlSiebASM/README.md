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