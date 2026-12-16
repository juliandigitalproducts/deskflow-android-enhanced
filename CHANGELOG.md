# Changelog – Deskflow Android (Enhanced Fork)

## 1.1.9

- Mehr Sicherheit: Bevor eine Verbindung ohne Verschlüsselung (ohne TLS) eingerichtet wird, fragt die App einmal
  ausdrücklich nach, weil Tastatureingaben und Passwörter sonst lesbar durchs Netzwerk gingen.

## 1.1.8

Mit dieser Version steuerst du dein Android-Smartphone oder -Tablet mit Tastatur, Maus und Trackpad deines
Computers – genau wie jeden anderen Bildschirm in Deskflow. Die App ist ein Deskflow-Client für Android und eine
erweiterte Abspaltung (Fork) von „deskflow-android“ von Jonathan Glanz. Hier ein Überblick über alles, was die App kann.

Die Version installiert sich wie gewohnt als Update über 1.1.x (gleicher Signaturschlüssel wie seit 1.1.0).

### Neu in dieser Version

- Es gibt jetzt zwei Download-Dateien: `arm64-v8a` für aktuelle 64-Bit-Geräte (fast alle Smartphones und Tablets)
  und `armeabi-v7a` für ältere 32-Bit-Geräte. Im Zweifel `arm64-v8a` nehmen.
- Die Lizenzhinweise (`NOTICE.txt`, `LICENSE.md`, `COPYING.txt`) liegen jetzt jedem Release als eigene Dateien bei.

### Verbinden

- Verbindung zu einem Deskflow-Server auf deinem Computer (z. B. Mac, Windows oder Linux) über das lokale Netzwerk.
- Einstellbar: Bildschirmname, Hostname oder IP-Adresse und Port des Servers.
- **Server automatisch finden** (standardmäßig an): Die App sucht im lokalen Netzwerk per mDNS/Bonjour und
  Netzwerk-Scan nach Deskflow-Servern – ohne Hostname oder IP-Adresse. Ändert sich die IP-Adresse des Servers,
  folgt die App ihm.
- **Netzwerk durchsuchen**: zeigt alle gefundenen Server mit Computername, Adresse und ob TLS verwendet wird;
  ein Tipp übernimmt den Server.
- Start/Stopp-Knopf, Verbindungsstatus („Verbinde …“, „Verbunden“, „Nicht erreichbar“, „TLS-Fehler“) und
  verständliche Fehlermeldungen mit Hinweisen zur Behebung, z. B. wenn der Server den Bildschirmnamen nicht kennt
  oder er schon vergeben ist.
- Protokoll in der App (filtern, leeren) und ein Testfeld, um Tastatur und Eingabe auszuprobieren.

### Sicherheit

- **TLS-Verschlüsselung** inklusive Client-Zertifikat („Require client certificates“, die Standardeinstellung von
  Deskflow). Das Zertifikat der App wird auf dem Gerät erzeugt und im Android Keystore aufbewahrt.
- Der Fingerabdruck dieses Geräts wird in den Einstellungen angezeigt, damit du ihn am Computer vergleichen kannst.
- **Server-Fingerabdruck bestätigen**: Beim ersten Verbinden zeigt die App den SHA-256-Fingerabdruck des Servers;
  erst nach deiner Bestätigung nimmt sie Eingaben an. Ändert er sich, wirst du erneut gefragt. Vertraute
  Zertifikate lassen sich in den Einstellungen wieder vergessen.
- Die automatische Suche wechselt nur zu Servern, denen du vertraust; unverschlüsselte Server werden nie
  automatisch gewählt. Ohne TLS warnt die App deutlich.

### Maus und Trackpad

- Sichtbarer Mauszeiger auf dem Android-Gerät.
- Linksklick = Tippen, gedrückt halten und bewegen = Ziehen, gedrückt halten ohne Bewegung = langes Drücken
  (danach bewegen zieht), Rechtsklick = langes Drücken (z. B. Kontextmenü), „Zurück“-Maustaste = Android-Zurück.

### Scrollen

- Scrollen mit Mausrad oder Trackpad, senkrecht **und** waagerecht; nichts scrollt weiter, wenn du aufhörst.
- Fünf Scroll-Modi: virtueller Finger, kurze Wischgesten, Schwung, feste Schritte und seitenweise (ohne Gesten).
- Einstellbar: Glättung, Scroll-Geschwindigkeit (25 % bis 300 %) und Scroll-Richtung getrennt für senkrecht und
  waagerecht (z. B. für natürliches Scrollen unter macOS).
- Jede Scrollbewegung bleibt in ihrer Hauptrichtung, damit kleine Seitwärtsbewegungen keine Tabs oder
  Startbildschirm-Seiten verschieben.

### Tastatur und Tastenkürzel

- Eigene Bildschirmtastatur „Deskflow Android Keyboard“, die den Verbindungsstatus anzeigt. Während einer
  Verbindung schaltet die App beim Öffnen eines Textfelds auf diese Tastatur um, damit Eingaben vom Computer
  ankommen; über den Tastatur-Umschalter oder den Stopp-Knopf geht es zurück zur gewohnten Tastatur.
- Systemaktionen per Tastenkürzel (Strg, Cmd/Meta oder Super): Zurück (Escape), Startbildschirm (+H),
  App-Wechsler (Alt+Tab oder Cmd+Tab), Benachrichtigungen (+0), Schnelleinstellungen (+Komma), Bildschirm sperren
  (+L), Screenshot (+4), Bedienungshilfen-Kurzbefehl (+Semikolon), Navigation mit den Pfeiltasten und Eingabetaste.
- Textbearbeitung: Alles auswählen, Kopieren, Ausschneiden, Einfügen, Rückgängig und Wiederholen mit den gewohnten
  Kürzeln, Auswahl mit Pfeiltasten, Rücktaste und Entfernen.
- Die Liste der Tastenkürzel ist in der App zu sehen.

### Zwischenablage

- Text-Zwischenablage mit dem Computer teilen, in beide Richtungen (Bilder werden nicht übertragen).
- Standardmäßig aus; Inhalte, die Apps als vertraulich markieren (z. B. Passwörter), werden nie gesendet.

### Datenschutz und Sprache

- Keine Konten, keine Werbung, keine Analyse, kein eigener Server: Daten werden nur mit dem Deskflow-Server
  ausgetauscht, den du einrichtest. Die App-Daten sind von Android-Sicherungen ausgenommen.
- Benötigt Android 14 oder neuer, die Bedienungshilfe (Eingaben ausführen, Zeiger anzeigen) und die
  Deskflow-Tastatur; Benachrichtigungen informieren über Verbindung, Zwischenablage und Tastatur.
- Oberfläche auf Deutsch und Englisch.

### Lizenz

- Freie Software unter der GNU General Public License, Version 2. Lizenzhinweise der Originalprojekte
  (deskflow-android von Jonathan Glanz, synergy-android und Synergy/Deskflow) stehen in `NOTICE`, `LICENSE.md`
  und `COPYING` im Quellcode und liegen jedem Release bei. Wer die App weitergibt, muss auch den passenden
  Quellcode anbieten.
- Inoffizielles, unabhängiges Projekt; nicht mit dem Deskflow-Projekt oder Symless verbunden.
