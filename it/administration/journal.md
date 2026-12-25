# Diario

La pagina **Diario** è accessibile alle persone che ne hanno il permesso. Ogni riga corrisponde a un'azione: data, livello, utente, modulo, azione, elemento, dettaglio. Permette la ricerca per parola, il filtro per livello (quello scelto e quelli più gravi) o per modulo, e l'ordinamento per colonna.

| Livello | Che cosa viene registrato | Conservazione predefinita |
|---|---|---|
| Critical | Pagina in errore (dettaglio tecnico in `docker compose logs app`), accesso bloccato dopo troppe password sbagliate. | 180 giorni |
| Warning | In più: permessi, link di accesso, account disattivati, eliminazioni, e ogni modifica di un elemento passato (con il vecchio valore). | 90 giorni |
| Info | In più: pubblicazioni, annullamenti, cambi di impostazioni, account creati. Livello predefinito. | 30 giorni |
| Debug | In più: ogni creazione, modifica e assegnazione. Il diario cresce in fretta. | 15 giorni |

Il livello si sceglie in Impostazioni, «Registro e debug». Si applica solo alle nuove righe, e i livelli inferiori non sono mostrati. Password, telefoni, motivi di assenza e contatti non sono mai ricopiati; viene annotato solo il fatto che sono cambiati.

Le durate di conservazione si impostano nello stesso posto, in giorni, una per livello (0: mai cancellato), senza un tetto comune. La CNIL, l'autorità francese per la protezione dei dati, raccomanda di conservare un diario da 6 mesi a 1 anno. Le righe scadute sono cancellate una volta al giorno, alla prima visita. Il diario è salvato nel database e compreso nei backup; non occorre prevedere alcuna rotazione di file.

*Traduzione automatica, correzioni benvenute.*
