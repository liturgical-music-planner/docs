# Repertoire

The **Repertoire** page lists the songs. The search covers the title, lyrics, name of the Mass setting, authors, shelf mark, notes or a songbook reference ("ABC 123"), ignoring accents and capitals. A song found by its lyrics is shown with an extract of the passage. The same search is used in programmes, contents, custom songbooks, merging and export. Song suggestions are shown as "Abbreviation number · title", which distinguishes songs with the same title that have a reference. The filters cover the part of the service and the liturgical season. "Not sung for a long time" puts forgotten songs first; "No score" keeps only those with no score at all in the repertoire.

## Sorting and grouping

The first list chooses the order: "By title", "Not sung for a long time", "By reference" or "By shelf mark". The **Group by** list arranges the songs under headings: Mass setting, part of the service, liturgical season, songbook or language. The chosen order applies within each group.

A song with several parts, seasons, songbooks or languages appears in each of those groups. Songs with no value are at the end, for example under "No Ordinary of the Mass".

## Acting on several items

With the "Manage the repertoire" permission, tick lines: a bar shows the number of ticked items and the possible actions. "Clear the selection" unticks everything.

| List | Actions |
|---|---|
| Songs | Add or remove a part of the service, a liturgical season or an Ordinary of the Mass; add to a custom songbook; archive or unarchive; delete. |
| Songbooks | Put in a category or remove it; attach as a supplement; delete. |
| Parts of the service | Add or remove a tag; delete. |
| Liturgical seasons | Delete. |
| Service types | Sort into a group; delete. |

## Permissions

| Permission | What it allows |
|---|---|
| View scores | Browse the whole repertoire. |
| Manage the repertoire | Songs, scores, songbooks, bulk upload, parts of the service, seasons and standard programmes. |
| Publish offered scores | Accept or refuse requests. |
| Put together programmes | The programmes of all services. |

Without "View scores", a person sees only the songs and scores of the published programmes where they are expected.

## Songs

A song has a single record, with as many scores as needed. A psalm with two musical settings makes two records. A similar title is flagged when creating one. The "Abbreviation number · title" reference precedes the title in lists (the song's first one), the programme and the viewer.

The record shows only the fields that are filled in; complete them with "Edit". The title typed at creation lets the application guess the part of the service (Kyrie, Gloria, Credo, Sanctus, Agnus Dei, Alleluia, Our Father), which is ticked in advance if none is and can be changed.

If the verses differ from the refrain, tick at the top of the record what changes (text, music, arrangement, harmonisation). Each ticked item then has two fields, refrain and verses, completed from known names. Languages are ticked as for a service: the most common are shown, the others under "+ Languages". Old values meaning "several languages" have been emptied and need to be ticked again.

A song's note is visible to everyone who sees the song. Do not write anything confidential in it.

**Merge** combines two duplicate records. Search for the other song by its title, lyrics or reference, then confirm: the one kept takes over the scores, references and programmes of the other. A song used in a programme, or for which other people have uploaded their score, cannot be deleted. **Archive** removes it from suggestions.

### Ordinary of the Mass

The **Ordinary of the Mass** field is optional. For a Kyrie, Gloria, Sanctus…, type the name of the Mass setting it belongs to. The song is then shown as "Kyrie · Messe du Jubilé 2025". Names already entered are suggested as you type.

Two songs with the same title that belong to two different settings are not flagged as duplicates.

### Words

When a repertoire score is uploaded, if the song's words are empty, they are extracted from the PDF. Check them: under a stave with several voices or languages, the words may be mixed up. A scanned PDF is an image, so the words must then be typed. Existing words are not replaced on upload, and nothing is extracted from a personal score.

The extraction leaves out titles, chords, credits, markers and page numbers. Words already saved do not change. To extract them again, open the song's record and click "Extract the words". Choose the score, check the text, then "Save": it replaces the current words.

In the words, a line break is kept. Write `**word**` for bold and `*word*` for italics.

The words are printed on the [song sheet](programmes.md#song-sheet).

## Scores

Scores are PDFs without a password. A score can be reserved for roles ("Organ" for organists), who receive it in a programme instead of the shared score. To change the file, use "Edit"; deleting the score would remove it from upcoming programmes.

A score or songbook opens in a window, with scrolling, page number, zoom (with two fingers on a phone) and download. The Esc key closes it. Pages are loaded one by one, starting from the one shown, so the waiting time does not depend on the size of the songbook.

### Default score

When a song has several published scores, the "Use as default" button names the one taken first, instead of the first in the list. It is labelled "Default". "Stop using as default" removes this choice. The "Manage the repertoire" permission is needed. A score reserved for roles cannot be the default score.

### My score

On a song's record, each person can add their own annotated score. Only they can see it, and it comes first in their programmes. "Offer to everyone" asks for it to be published. Once published, it can be changed only by repertoire managers.

### Upload scores

**Upload scores** accepts up to 500 PDFs at a time. The file name suggests a title, and nothing enters the repertoire before you have checked it. Files awaiting checking are visible only to you.

## Songbooks

A songbook has a name, an abbreviation and, if it has been scanned, its complete PDF.

The list of songbooks shows the covers; an icon button switches to the list view. The search covers the name, abbreviation or category. You can also filter by category and show only the "Scanned" songbooks.

### A songbook's record

Clicking a songbook opens its record: cover, abbreviation, category, number of songs, PDF, supplements and contents. When the songbook has a PDF, clicking the cover opens it. "Edit the contents" opens the page for adding songs.

The cover is the image sent under "Edit" (JPEG, PNG or WebP, 15 MB at most). Without an image, it is the first page of the PDF, or failing that a drawing with the title and abbreviation.

To correct the PDF, use the "Replace the PDF" link on the record. The application asks for confirmation: if the pages are shifted, the songs in the contents point to the wrong page.

### Supplements

A songbook can be the supplement to another, for example a book of descants. Choose the main songbook under "Supplement to". The supplement does not appear in the list of songbooks: open it from the main songbook's record. A supplement cannot have a supplement, and a songbook that has supplements cannot become one.

### Contents

In the contents, choose "Number" (a figure), "Reference" (free text, for example "10 bis") or "Celebration", fill in the field, search for the song and click it. If it does not exist, "Create" opens its record on the spot. Nothing is saved until you click "Add to the contents" or "Create the song and add it".

The **Category** field is optional. Categories already entered are suggested as you type. A category no longer given to any songbook is no longer suggested. The list of songbooks can be sorted "By name", "By abbreviation" or "By number of songs". "Group by category" arranges it under headings, with "No category" at the end.

If you give the pages, the song also receives the score extracted from the songbook. These are the pages of the PDF, not the printed page numbers. The PDF is shown beside the form and keeps its position while you add and remove entries; "First page" and "Last page" fill in the fields with the page shown.

For a psalter, "Celebration" offers the days of the liturgical calendar, searched by their names: a few words of the name are enough to find a weekday of Advent, for instance. Add the year of the cycle if needed. A recognised name takes the calendar's spelling; any other is kept as typed. The contents are sorted according to the liturgical year and the song is suggested first for that celebration.

## Custom songbooks

A custom songbook brings together songs and scores already in the repertoire, in the order you want, for example for a wedding or a pilgrimage. The permissions are those of songbooks: "View scores" to open it, "Manage the repertoire" to create, change or delete it.

1. On the songbooks page, click "New custom songbook".
2. Type the title and, if you wish, the subtitle, place and date.
3. Add the songs with "Add a song", then put them in order with the handle or the arrows.
4. For each song, tick the scores to include. Only published scores are offered; the main one is ticked by default.
5. Click "Save".

A songbook contains 300 songs at most. Beyond about 200 MB of scores, it cannot be produced as a single PDF: a message then replaces the buttons. Remove scores, or split it into two songbooks.

On the songbook's page, "Scores (PDF)" produces the simple version: cover page, contents, then scores. "Optimised for booklet printing" makes a score of two pages or more begin on the left of a double page, after a blank page if necessary.

### Cover page

It is changed in Settings › Repertoire, in the field for the cover page of custom songbooks. One line of the field gives one line of the PDF. Empty field: the original page.

| Variable | Replaced by |
|---|---|
| `{logo}` | the logo |
| `{equipe}` | the name of the department and of the organisation |
| `{titre}` | the title of the songbook |
| `{lieu}` | the place |
| `{date}` | the date |
| `{livret}` | the subtitle of the songbook |

A line with an empty variable disappears.

## Parts of the service, seasons and standard programmes

They are managed in **Service structure**. The lists supplied can be freely changed. The songs of a season linked to the calendar are suggested first on those dates.

A part of the service carries **tags** (Mass, procession…): tick existing ones or type new ones, separated by commas. A tag with no part of the service disappears.

The **reuses the score of** setting is used when [one page serves two parts of the service](programmes.md), for example the psalm and the acclamation. The part chosen must not itself reuse another.

The **standard programme** of a service type (the "Standard programme" button on its line, in Service types) defines the parts shown at the start of a programme. Put them in order by drag and drop, independently of the order of the parts. The parts to be added are grouped by tag (collapsible groups, filter). "Copy from…" replaces the standard programme with that of another type, after confirmation.

On a new installation, the parts of the Mass carry the "Mass" tag. An update does not change your tags.

### Days of a part of the service

Under each part of the standard programme, choose the days on which it is planned: every day, "Sundays", "Sundays and solemnities", "Sundays, solemnities and feasts" or "Weekdays (except solemnities and feasts)", and if needed "except during Advent" or "except during Lent". These exclusions apply to neither solemnities nor feasts. Holy Week counts with Lent.

For a Mass, "Apply the usual rules of the Mass" sets the Gloria (Sundays, solemnities and feasts, except Advent and Lent) and the Prayer of the Faithful (Sundays and solemnities). A new installation already has these rules.

A part excluded during both Advent and Lent, like the Gloria, is also excluded on 2 November, even on a Sunday. The box "except on weekdays within the Octave of Easter" removes a part on the weekdays of that octave.

Changing a rule does not change existing programmes. The application offers to adapt the upcoming programmes that still have no song or text: untick those to leave, then click "Adapt these programmes".

## Exporting and importing

These two buttons on the **Repertoire** page are used to copy songs from one instance to another.

### Exporting

**Export everything** downloads all songs that are not archived, without any filter. Tick "Include archived songs" to add them; the box is unticked. Otherwise, choose the songs with the filters, whose lists are collapsed, then click "Download the selection".

The export produces a zip file of the chosen songs, with their published scores. Unpublished personal scores are not included. A songbook's PDF is attached in full if it is used by an exported song. Uploaded cover images are attached with their songbook.

The filters cover the text (title, lyrics, author, shelf mark, songbook), people (author, composer, arranger, harmoniser), songbooks, parts of the service, liturgical seasons, languages, whether there is a score, and archived songs. Several choices within one filter add up; different filters combine. Without a filter, all songs that are not archived are exported. The number of songs selected is shown before the button.

### Importing

1. Open **Import**, choose the zip file and click "Send and check". Nothing is added yet.
2. Check the preview: songs to add, songs already there, songbooks, parts of the service and liturgical seasons to add, unknown roles.
3. Click "Add to the repertoire", or "Abandon this import".

Importing changes nothing that exists. A song is already there if it has the same title, authors and shelf mark, or the same title and number in a songbook with no contrary author. Two songs from different Mass settings remain distinct. A song already there is left as it is, scores included. An added song with the same title as another is flagged. Songbooks are recognised by their abbreviation.

A score reserved for roles that do not exist here will be offered to everyone. To avoid this, create those roles first, then reload the preview.

The file is limited to 2 GB and 10,000 files, and each PDF to the maximum size set in the application. Above 2 GB, export in several goes using the filters. A new upload replaces your unconfirmed import.

### History and deleting an import

The **Import** page lists the imports. Open one to see the songs added. "Delete this import" shows what will be deleted before confirmation. Songs placed in a programme or changed since the import are kept.

*Automatic translation, corrections welcome.*
