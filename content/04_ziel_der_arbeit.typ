= Ziel der Arbeit <ziel>

Aus der in @problem beschriebenen Lücke ergibt sich ein Ziel, das Hardware und Software verbindet: ein Kühlanhänger, der ohne Stromnetz auskommt, und eine Anwendung, über die er vermietet wird.

== Hauptziel

Ziel der Arbeit ist die Entwicklung eines solarbetriebenen Kühlanhängers für Fahrräder als Prototyp sowie einer Webanwendung, über die solche Anhänger an festen Standorten angeboten, gebucht und verwaltet werden können. Der Anhänger soll gekühlte Ware während eines Verkaufstages ohne Netzanschluss bereithalten und von einem handelsüblichen Fahrrad gezogen werden können. Die Webanwendung soll nicht nur für den Prototyp, sondern für eine Flotte mehrerer Anhänger ausgelegt sein.

Am Ende der Arbeit liegen ein fahrbereiter Prototyp, eine lauffähige Webanwendung sowie eine Dokumentation von Konzept, Umsetzung und Erprobung vor.

== Teilziele

Das Hauptziel gliedert sich in zwei Stränge, die weitgehend unabhängig voneinander bearbeitet werden und erst bei der Erprobung zusammenkommen. Beide folgen demselben Ablauf aus Anforderungen, Konzept, Umsetzung und Test.

=== Anhänger

Am Anfang steht die Ermittlung der rechtlichen und technischen Anforderungen an den Anhänger. Grundlage dafür sind insbesondere §§ 63a und 67a StVZO @stvzo // QUELLE: StVZO
sowie DIN EN 17860-7, die für Lastenanhänger bis 600 kg den Stand der Technik beschreibt @din_en_17860_7. // QUELLE: DIN EN 17860-7
Daraus entsteht ein Anforderungskatalog, gegen den der Prototyp später geprüft wird.

Darauf aufbauend wird das Energiesystem ausgelegt. Aus dem Verbrauch des Kühlgeräts und dem Solarertrag am Standort Augsburg @pvgis // QUELLE: PVGIS
werden die Leistung des Solardachs und die Kapazität des Speichers bestimmt, und es wird ein geeignetes Kühlgerät ausgewählt. Als Kriterium gilt, dass die Kühlung an einem Sommertag einen Verkaufstag von acht Stunden ohne Netzanschluss überbrücken muss.

Eine erste Abschätzung zeigt, dass dieses Ziel erreichbar ist. Sie wurde mit dem Werkzeug für netzunabhängige Anlagen in PVGIS berechnet, das auf Strahlungsdaten der Jahre 2005 bis 2020 für Augsburg beruht @pvgis. Angenommen wurden ein waagerecht liegendes Solarmodul mit 300 Wp, was etwa der Dachfläche des Anhängers entspricht, ein Lithium-Eisenphosphat-Akku mit 1,28 kWh, der höchstens bis auf 10 % entladen wird, sowie ein Verbrauch von 0,8 kWh pro Tag für ein kleines Kompressor-Kühlgerät mit 12 V im Dauerbetrieb, einschließlich häufigen Öffnens. Unter diesen Annahmen reicht der Strom von Juni bis August an mindestens 90 % der Tage aus, im April, Mai und September an 61 bis 82 % der Tage, während von Oktober bis März ohne Laden am Netz kein zuverlässiger Betrieb möglich ist. Die Werte hängen allerdings stark von der Wahl des Solarmoduls, des Speichers und des Kühlgeräts ab und dienen hier nur als Nachweis der grundsätzlichen Machbarkeit; die eigentliche Auslegung ist Teil der Arbeit.

Anschließend wird der Anhänger konstruiert. Der Aufbau basiert auf Aluminium-Systemprofilen und ist höchstens 1000 mm breit, damit vorne keine Leuchte vorgeschrieben ist @stvzo[§ 67a]. Zur Konstruktion gehören außerdem die Beleuchtung, eine Feststellfunktion, ein Schutz gegen Diebstahl und Vandalismus beim Abstellen sowie Werbeflächen an den Seiten.

Besondere Aufmerksamkeit gilt der Verbindung zum Fahrrad. Für die Kupplung wird ein Konzept erarbeitet, mit dem sich der Anhänger an handelsübliche Fahrräder anhängen lässt und das die Vorgaben der DIN EN 17860-7 erfüllt. Danach darf der Drehpunkt der Kupplung bei einachsigen Anhängern mit starrer Deichsel höchstens 400 mm über der Fahrbahn liegen, das Fahrrad muss sich gegenüber dem Anhänger um mindestens 40° nach jeder Seite drehen lassen, und eine zweite Sicherung muss verhindern, dass sich Fahrrad und Anhänger bei einem Versagen der Kupplung vollständig trennen @din_en_17860_7[Abschn. 5.12, 5.13]. Eng damit verbunden sind die Lasten, die auf das Zugfahrrad wirken. Die Stützlast an der Kupplung soll nach der Norm zwischen 5 und 15 % des Gesamtgewichts des Anhängers betragen @din_en_17860_7[Abschn. 5.12.1] und muss zu der Belastung passen, die der Hersteller des Zugfahrrads zulässt. Die Verteilung der Last auf Achse und Kupplung wird deshalb zusammen mit einer Gewichtsbilanz bestimmt. Diese entscheidet auch, ob der Anhänger unter der Grenze von 100 kg Gesamtmasse bleibt, ab der DIN EN 17860-7 eine Auflaufbremse verlangt @din_en_17860_7[Abschn. 5.8.1], oder ob eine solche Bremse vorgesehen wird.

Schließlich wird der Prototyp aufgebaut und in einem Feldtest erprobt. Dabei werden Innentemperatur, Solarertrag und Ladezustand des Speichers über einen Verkaufstag gemessen. Zusätzlich werden die Anforderungen der Norm geprüft, die sich ohne Prüfstand nachweisen lassen, etwa die Feststellfunktion an 16 % Gefälle und die statische Kippstabilität @din_en_17860_7[Abschn. 5.9, 5.10].

=== Webanwendung

Die Webanwendung wird von den Anwendungsfällen her entwickelt. Zunächst werden deshalb die Stakeholder bestimmt. Im Mittelpunkt stehen die Mieter, etwa Vereine, Initiativen oder kleine Verkäufer, die einen Anhänger gegen eine Gebühr mieten und aus ihm selbst verkaufen, sodass der Erlös bei ihnen bleibt. Ihnen gegenüber steht der Betreiber, dem die Anhänger gehören und der sie vermietet, Standorte und Preise festlegt und die Buchungen verwaltet. Hinzu kommen die Standorte, an denen die Anhänger abgestellt und übergeben werden, sowie die Kundschaft am Anhänger, die mit der Anwendung selbst nicht in Berührung kommt.

Aus den Stakeholdern werden die Rollen und ihre Berechtigungen abgeleitet, also wer welche Daten sehen und ändern darf. Besucher ohne Konto sehen die Standorte, die verfügbaren Anhänger und die Preise. Registrierte Mieter können darüber hinaus Buchungen anfragen und ihre eigenen Buchungen und Dokumente einsehen. Der Betreiber verwaltet als Administrator Anhänger, Standorte, Preise und Nutzer, bestätigt oder lehnt Buchungen ab und hat Zugriff auf alle Daten. Ob die Standorte eine eigene Rolle erhalten, etwa um Übergaben zu bestätigen, wird in der Anforderungsanalyse entschieden.

Auf dieser Grundlage wird die Webanwendung umgesetzt. Kern ist ein Buchungssystem, in dem Mieter die Verfügbarkeit eines Anhängers in einem Kalender prüfen, einen Zeitraum anfragen und die anfallende Mietgebühr sehen, bevor der Betreiber die Buchung bestätigt. Für die Verwaltung der Standorte wird jedem Anhänger ein Standort zugeordnet und auf einer Karte auf Basis von OpenStreetMap dargestellt, mit Links zur Navigation in gängigen Kartendiensten. Ob zusätzlich die aktuelle Position eines Anhängers über einen GPS-Empfänger erfasst wird, wird ebenfalls in der Anforderungsanalyse entschieden. Buchungsanfragen und Bestätigungen werden als Dokumente erzeugt und abgelegt, sodass Mieter und Betreiber sie jederzeit abrufen können; Formulare wie Mietvereinbarung oder Übergabeprotokoll sowie die Buchungsdaten lassen sich exportieren. Ob dafür eine bestehende Verleihsoftware wie CommonsBooking um Mietgebühren erweitert @commonsbooking_github oder eine eigene Anwendung entwickelt wird, wird zu Beginn der Umsetzung anhand der Anforderungen entschieden.

Zuletzt wird die Webanwendung auf einem Server bereitgestellt, entweder auf einer virtuellen Maschine im Rechenzentrum der Hochschule oder bei einem Webhoster. Die zentralen Abläufe, also Registrierung, Buchung und Bestätigung, werden mit automatisierten Tests abgedeckt.

== Abgrenzung

Da in der Arbeit nur ein Prototyp entsteht, entfallen eine vollständige Prüfung nach DIN EN 17860-7 mit Dauerprüfungen am Prüfstand sowie eine Zertifizierung des Anhängers. Ebenso sind weder eine Serienfertigung noch ein elektrischer Hilfsantrieb vorgesehen.

Auf Seiten der Software wird keine native App entwickelt; stattdessen entsteht eine Webanwendung, die auch auf Smartphones nutzbar ist. Die Mietzahlung wickelt die Anwendung nicht selbst ab: Sie zeigt die Preise an, abgerechnet wird außerhalb der Anwendung.

Auch der Betrieb ist bewusst eingegrenzt. Der Mieter verkauft selbst aus dem Anhänger, sodass ein unbetreuter Selbstbedienungsbetrieb mit Bezahlterminal oder einer Erkennung entnommener Ware nicht Teil der Arbeit ist. Lebensmittel- und gewerberechtliche Fragen des Verkaufs sowie die Gründung einer Betreiberfirma werden ebenfalls nicht behandelt.
