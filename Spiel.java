import javax.swing.JOptionPane;

public class Spiel
{
    public static void main(String[] args){
        // Begrüßung im Fenster
        JOptionPane.showMessageDialog(null, "Hallo, willkommen beim Zahlenraten! (Fenster)" );
        
        // Begrüßung auch in der Konsole
        System.out.println("Hallo, willkommen beim Zahlenraten! (Konsole)");
        
        // Nach Namen oder Spitznamen fragen
        String anrede = JOptionPane.showInputDialog("Wie darf ich dich ansprechen?");
        
        // Spieler sagen, dass das Spiel startet
        JOptionPane.showMessageDialog(null, "Hallo "+anrede+", wenn du \"OK\" klickst, wird das Spiel starten" );
        
        // Zufallszahl zwischen 1 und 100 wählen
        int gesuchteZahl = zufallsZahlErzeugen();
        
        // Variable für die geratenen Wert
        int gerateneZahl = -1;
        
        // counter4
        int versuche = 0; // Zählt, wie oft geraten wurde
        
        //  weitermachen bis der zahl eerraten wurde
        do {
            // nach einer Zahl fragen
            String text = JOptionPane.showInputDialog("Welche Zahl rätst du?");
            
            // Text in eine Zahl umwandeln
            gerateneZahl = Integer.parseInt(text);
            
            // Zähler um 1 erhöhen
            versuche++;
            
            if (gerateneZahl == gesuchteZahl){ 
                // beim Richtig gereaten zahl
                JOptionPane.showMessageDialog(null, 
                    "Herzlichen Glückwunsch "+anrede+", du hast richtig geraten ("+gesuchteZahl+")!\n" +
                    "Du hast "+versuche+" Versuche gebraucht.");
            } else {
                // beim Falsch gereaten zahl
                JOptionPane.showMessageDialog(null, 
                    "Leider falsch, "+anrede+". "+gerateneZahl+" ist nicht richtig. Versuche es nochmal!");
            }
        } while (gerateneZahl != gesuchteZahl); // Wiederholen, bis die Zahl stimmt
    }

    // Diese Methode gibt eine Zufallszahl von 1 bis 100 zurück
 public static int zufallsZahlErzeugen(){
        double d = Math.random();        
        System.out.println(d);
        d= d * 100; // 0,513 => 51,3 0,0001= 0,01 0,999999 => 99,99
        System.out.println(d);
        d = d+1; // 0,01 = 1,01    99,99 => 100,99
        System.out.println(d);
        int gesuchteZahl = (int) d; // 1,00001  => 1 1    51,3=>51   100,9999 => 100)
        System.out.println(gesuchteZahl);
        return gesuchteZahl;
    }
}