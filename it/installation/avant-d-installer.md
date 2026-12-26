# Prima di installare

Liturgical Music Planner, o LMP, è un'applicazione web libera per la pianificazione della musica liturgica: celebrazioni, repertorio e spartiti, organi, rubrica. Si installa su un server. Questa pagina aiuta a decidere se potete farlo.

## Provare prima

La demo si trova a questo indirizzo: <https://demo.liturgicalmusicplanner.org>. Non c'è nulla da installare.

- La pagina di accesso mostra account inventati.
- La demo si può consultare. Nulla può esservi modificato.
- I dati sono azzerati ogni notte alle 3, ora di Parigi.

## Chi può installare

In genere, l'installazione richiede di digitare comandi su un server. Se non l'avete mai fatto, chiedete aiuto: un volontario che gestisce server, un informatico o il servizio informatico della diocesi.

La persona che usa l'applicazione non deve essere per forza quella che la installa.

La persona che installa deve saper:

- collegarsi al server a distanza ed eseguire comandi;
- impostare il nome di dominio e le porte di rete;
- mettere sul server i due file preparati dal [generatore](https://setup.liturgicalmusicplanner.org/).

Alcuni [fornitori di hosting](hebergeurs.md) permettono di installare senza riga di comando. Queste procedure non sono state provate con LMP.

## Cosa serve

- Un server, cioè un computer sempre acceso.
- Un nome di dominio, cioè l'indirizzo del sito, per un accesso da Internet.
- Un account per l'invio di e-mail. È facoltativo ma consigliato.
- Uno spazio di archiviazione online per i backup, fuori dal server. È facoltativo.

I dettagli tecnici sono nei [prerequisiti](prerequis.md).

### Memoria e disco

L'applicazione e il suo database usano circa 200 MB di memoria a riposo. Il consumo sotto forte carico non è stato misurato. Prevedete 2 GB di memoria.

Le immagini Docker, cioè i file del software, occupano circa 1 GB di disco. Gli spartiti si aggiungono. Prevedete 20 GB di disco.

## Il costo e il tempo

Il software è gratuito, con licenza AGPL-3.0. I prezzi qui sotto sono stati rilevati il 25 dicembre 2026. Controllateli prima di ordinare.

| Spesa | Prezzo indicativo |
| --- | --- |
| Piccolo server | circa da 5 a 12 € al mese, secondo il fornitore, la durata dell'impegno e l'IVA |
| Nome di dominio `.fr` | circa 10 € all'anno |

Secondo il fornitore, anche l'invio di e-mail può essere a pagamento.

La durata di un'installazione e il tempo di manutenzione al mese non sono ancora stati misurati.

## Dopo l'installazione

Qualcuno deve occuparsi dell'applicazione nel tempo.

- Configurare i [backup](sauvegardes.md). Sono cifrati con una passphrase. Senza di essa sono illeggibili.
- Conservare fuori dal server la passphrase e il file di configurazione `.env`.
- Fare gli [aggiornamenti](mise-a-jour.md), dopo un backup.
- [Ripristinare](sauvegardes.md#ripristinare) in caso di guasto.
- Riservare l'accesso al server a persone di fiducia. Questo accesso dà tutti i permessi sull'applicazione.

## I dati personali

L'applicazione registra nomi e indirizzi. Si applica il GDPR, il regolamento europeo sui dati personali. Questa parte non è un parere legale.

Prima di aprire l'applicazione alle persone:

1. Verificate con la diocesi chi è il titolare del trattamento. Chiedete se c'è un responsabile della protezione dei dati (DPO). È obbligatorio soprattutto per gli enti pubblici e per i trattamenti su larga scala.
2. Iscrivete il file nel [registro dei trattamenti](https://www.cnil.fr/fr/RGPD-le-registre-des-activites-de-traitement) (in francese).
3. Informate le persone. La CNIL, l'autorità francese per la protezione dei dati, propone [esempi di informative](https://www.cnil.fr/fr/passer-laction/rgpd-exemples-de-mentions-dinformation) (in francese).
4. Scegliete la base giuridica, cioè la ragione che autorizza a registrare questi dati.
5. Trattate come sensibili i dati che possono rivelare la religione.
6. Verificate che un contratto di responsabile del trattamento vi leghi al fornitore di hosting (articolo 28 del GDPR). Spesso si trova nelle sue condizioni.
7. Per i minori, raccogliete il consenso dei genitori e inserite il minimo. Vedete la [raccomandazione della CNIL sul consenso dei genitori](https://www.cnil.fr/fr/recommandation-4-rechercher-le-consentement-dun-parent-pour-les-mineurs-de-moins-de-15-ans) (in francese).

L'applicazione permette di redigere le pagine «Note legali», «Dati personali» e «Cookie» (vedete [Informativa e consenso](../administration/information-et-accord.md)). Permette anche di impostare le durate di conservazione e di anonimizzare un account. La cancellazione automatica va attivata nelle impostazioni.

## Se non potete installarla

Provate la demo per vedere se l'applicazione fa per voi. Cercate poi una persona o un servizio che accetti di ospitarla per voi.

*Traduzione automatica, correzioni benvenute.*
