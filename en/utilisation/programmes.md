# A service's song programme

On a service page, **Put together** opens the programme without leaving the page. You need the "Put together programmes" permission, or to hold at that service a position whose role is set to put together the programme for its services (by default the choir director; this can be changed in Roles).

## Putting it together

- A line's search offers only the songs for that part of the service, with first those that a songbook suggests for the day's celebration, then those of the liturgical season. Typing a few letters filters these songs; "Show all" opens the whole repertoire.
- Suggested songs are shown as "Abbreviation number · title" when they have a reference.
- With the "Manage the repertoire" permission, a "Create …" link ends the list after you have typed something. It opens the new song's record in a new tab; the programme in progress stays open.
- The "Custom…" part of the service is named by hand and searches the whole repertoire.
- The handle or arrows change the order, "+" adds a song to the same part, the cross removes the line. A line may contain only a text ("Silence").
- "Copy another programme…" replaces the lines shown. Nothing is saved until you press the button.

The search also covers lyrics.

To prepare several services one after another, see [Prepare programmes](preparer-programmes.md).

## One score for two parts of the service

When the same page serves two songs, for example the psalm and the acclamation, the second can reuse the score of the first. In the line's **Score** list, choose "Same score as “…”".

This choice is offered when the part of the service has the setting **reuses the score of** (in **Service structure**, on the part). The programme pre-selects it and you can change it on each line. The PDF prints the page only once. It does the same when two songs occupy the same pages of a songbook.

A new installation already links the acclamation to the psalm. After an update, make this setting yourself.

## A programme made outside the application (PDF)

If the programme is prepared in other software, the people who put together programmes can send it as a single PDF with the service's **Send a PDF** button.

- The PDF hides the programme entered in the application. **Remove the PDF** erases the file and brings back the programme entered.
- It is visible as soon as it is sent, with no publication step.
- Signed-in people who have access to the service see it, as do assigned guests, through their link, even without permission for scores. Nobody else sees it.
- **View the programme (PDF)**, **Download**, **Replace the PDF** and **Remove the PDF** are on the service.

## Publication

A draft is visible only to the people who put programmes together. Once the programme is published, each save that changes it tells the people assigned. "Return to draft" hides it from the team until the next publication; they are told, unless that option is unticked in Settings, Repertoire. If someone else has changed the programme in the meantime, the application says so before overwriting their work.

## PDF header

The header of the cover page and of the song sheet is changed in Settings › Repertoire, in the programme header field. One line of the field gives one line of the PDF. Empty field: the original header.

| Variable | Replaced by |
|---|---|
| `{logo}` | the logo |
| `{equipe}` | the name of the department and of the organisation |
| `{titre}` | the service |
| `{celebration}` | the celebration of the day |
| `{date}` | the date and time |
| `{lieu}` | the place |
| `{langues}` | the languages of the service |
| `{livret}` | the names of the songbooks the songs come from |

A line with an empty variable disappears. Items unticked under "Programme cover page" are removed from the header.

The original header is compact: the logo, the name of the department and organisation, then the date, place and languages on one line.

## Exporting a programme

A programme can be exported (PDF, song sheet, period) only if the service is published and the programme is published with at least one song, or replaced by an uploaded PDF. A draft or an empty programme cannot be exported, whatever the account.

When only the publication of the service is missing, its page reminds the people who put programmes together or publish the planning.

## My scores (PDF)

Each person expected can open and download a single file: a cover page with the contents, then their scores in order. For each song, their personal score is used; failing that, the one reserved for their role at that service; failing that, the one chosen in the programme. A song with no score stays in the contents with a note. The numbers in the contents are the pages of the file, repeated at the top right of each score. The contents keep the songbook reference ("abbreviation number") where there is one.

The "Scores (PDF)" button produces the simple version, with no blank pages added. Three other buttons are available.

Optimised for booklet printing
: The same file, but a score of two pages or more begins on the left of a double page, after an unnumbered blank page if necessary. The order of the programme is kept.

Programme only
: The cover page without scores, visible to whoever can see the programme.

Song sheet
: The programme as a cover, with titles, references and notes, then the words of the songs. See [Song sheet](#song-sheet).

## Song sheet

The first page repeats the programme. The following pages give the words, in the order of the programme. A song placed twice is printed only once. A song without words appears only in the programme.

The words are reserved for people who can download the scores of the service. Others get the sheet with the programme only.

The words are printed as they are in the song's record, including words [extracted from a PDF](repertoire.md#words) and not yet checked. Check them before printing.

There are two settings in Settings › Repertoire:

- "Print the lyrics on the song sheet", ticked by default. Unticked, the sheet contains only the programme.
- The format of the song sheet: A4 landscape folded as a booklet (by default), A4 portrait or A5 portrait.

As a booklet, two A5 pages are placed on each side of a landscape A4 sheet. Print double-sided. If there are several sheets, keep them in order and fold them together.

## Readings

For service types whose standard programme asks for it, the references of the readings are shown above the programme. They are entered by hand.

## AELF readings

On the page of a service or of its programme, the **Readings** button shows the texts of the Mass or of the office of the day. It appears when the service type has its AELF office field filled in.

- The application chooses the celebration from the time and celebration of the service. The tabs let you change it. If several days or several Masses are possible, it asks you to choose.
- At First Vespers, the header reads "First Vespers:" followed by the name of the following day.
- The texts are read from the AELF site when you ask for them. They are neither saved nor included in PDFs, and carry the notice "Textes liturgiques © AELF, Paris". They are in French.
- You must be signed in with an account. Guests' private links do not show them.
- The region (France by default) is set in Settings › Language and calendar.
- AELF publishes its texts about ten months ahead.

## Programmes for a period

On the planning page, **Programmes (PDF)** brings together in one file the programmes of a period, without the scores. The dates offered are those of the week or month displayed.

Three filters narrow the file:

- **Services**: a group or a service type;
- **Sundays and feasts only**;
- **Only those that concern me**: the services where you hold a position.

On the home page, **My programmes (PDF)** opens the same page with this last filter ticked.

The file contains the services you can open one by one, without cancelled services. Programmes sent as PDF are included as they are. If some services of the period cannot be included (service not published, or no published programme with songs), the application lists them before the download; click **Download** again to get the file.

The period is 366 days at most. The uploaded PDFs it contains must not exceed 200 MB in total.

## Guests

Through their access link, a guest sees the published programme of their services (collapsed; "View the songs" opens it), opens their scores and sees the names and roles of the rest of the team, without contact details. A programme in preparation shows "Not published". If they hold a position that puts programmes together, they can also edit the programme until the end of the service. This power belongs to anyone who has the link, which can be revoked and expires.

*Automatic translation, corrections welcome.*
