# Tweestapsverificatie

Elke gebruiker kan ze inschakelen bij **Mijn profiel › Tweestapsverificatie**.

## Middelen

Na het wachtwoord wordt een code gevraagd. Die komt van een app die codes maakt (QR-code of sleutel) of wordt per e-mail verstuurd, als de installatie e-mails verstuurt. Een van beide of allebei kunnen actief zijn, en één code is genoeg om aan te melden. Als de app actief is, wordt niet vanzelf een e-mail verstuurd; de knop ‘Een code per e-mail ontvangen’ verstuurt er een als ook e-mail actief is.

De e-mail bevat ook een link, die u in dezelfde browser opent. Bij het aanmelden vult hij de code al in. Bij het toevoegen van dit middel leidt hij naar een scherm dat niets bevestigt vóór u op ‘De toepassing binnengaan’ klikt, met het vakje ‘Op dit toestel 30 dagen lang geen code meer vragen’.

## Toevoegen, verwijderen, vervangen

Elk middel voegt u apart toe en verwijdert u apart, en de app kan worden vervangen (nieuwe telefoon). Voor toevoegen, verwijderen, vervangen en nieuwe codes maken is uw huidige wachtwoord nodig. Als u het laatste middel verwijdert, gaat de tweestapsverificatie uit, behalve als ze verplicht is.

Elk middel toont sinds welke datum het actief is, behalve die van vóór de data werden bijgehouden. De app kan een naam krijgen (niet verplicht, 40 tekens), die u op deze pagina kunt wijzigen en die wordt gewist bij verwijderen of bij een andere telefoon.

Bij elke activering, toevoeging, verwijdering, vervanging, nieuwe reeks codes of verwijdering door een beheerder krijgt de persoon een waarschuwing per e-mail zonder code of geheim, als de installatie e-mails verstuurt. Het activeren, toevoegen of vervangen van een middel en ‘Mijn toestellen vergeten’ sluiten zijn andere sessies; de huidige sessie blijft open.

## Noodcodes en onthouden toestellen

- De veiligheidsset bevat tien noodcodes voor eenmalig gebruik, die maar één keer worden getoond bij de activering of bij het maken van nieuwe codes. Druk ze af. De knop ‘Kopiëren’ kopieert een code per regel, niets anders; de codes zijn niet genummerd.
- Bij het aanmelden stelt ‘Ik heb geen toegang tot dit middel’ het andere actieve middel voor, daarna de noodcodes, die nergens eerder worden vermeld.
- Het vakje ‘Dit toestel 30 dagen onthouden’ maakt dat u 30 dagen geen code moet invoeren. ‘Mijn toestellen vergeten’ heft dat op en sluit de andere sessies, net als elke wijziging van het wachtwoord of toevoeging van een middel. Deze knop trekt ook de [verbonden assistenten](assistants.md) van het account in.

## Verplichting

U stelt ze in bij Instellingen › Beveiliging (niemand, beheerders, iedereen). De betrokkenen zien gedurende 14 dagen na hun eerste bezochte pagina een herinnering; daarna is alleen nog het activeren toegankelijk. Externen vallen er niet onder.

Een beheerder die onder de verplichting valt, moet de app hebben en kan ze niet verwijderen. E-mail alleen is niet genoeg, maar mag erbij komen: een beheerder die alleen e-mail heeft, meldt zich nog met een e-mailcode aan en kan na de termijn alleen de pagina openen om de app toe te voegen. Voor de andere accounts is een van beide middelen genoeg. Zonder verplichting kiest een beheerder zelf.

## Van e-mailadres veranderen

Om het adres te veranderen van een account dat zijn codes per e-mail krijgt, hebt u ook het recht ‘Rechten toekennen’ nodig. Wilt u uw eigen adres veranderen, verwijder dan eerst het middel e-mail, nadat u de app hebt toegevoegd als er alleen e-mail is.

## Blokkering en herstel

- Na 10 verkeerde codes wordt het account 5 minuten geblokkeerd, in welke sessie ook. De blokkering wordt in het logboek geschreven.
- Na 30 geweigerde codes in 24 uur wordt het account 24 uur geblokkeerd. De persoon krijgt bij de eerste blokkering een e-mail. ‘Wachtwoord vergeten’ (nieuw wachtwoord) heft de blokkering op.
- Als de persoon niet meer bij zijn account kan, klikt een beheerder (recht ‘Rechten toekennen’) bij Gebruikers op ‘De tweestapsverificatie verwijderen’ en stuurt daarna een nieuwe toegangslink.
- Voor de laatste beheerder voert u op de server de volgende opdracht uit, die het account ook beheerder maakt: `docker compose exec app python manage.py create_admin adresse --remove-two-factor`.

*Automatische vertaling, verbeteringen welkom.*
