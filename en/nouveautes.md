# What's new

The changes in each version are on the
[releases page](https://github.com/liturgical-music-planner/lmp/releases).

## 0.2.0

- Installation wizard in the browser.
- E-mail server and time zone set in the application.
- Only the domain of `URL_PUBLIQUE` is accepted.
- Backups to several locations, connection to Nextcloud without typing a password, backups run without anyone visiting, server folder of your choice.
- The contact details of an accepted organ request are kept as long as the same e-mail address keeps booking.
- The "HSTS off" notice has gone; "automatic erasure not turned on" is now a warning.
- Languages of services are now an option.
- A part of the service can reuse the score of another, for example the acclamation that of the psalm.
- A programme made outside the application can be sent as a PDF.
- AELF readings on the service page.
- Liturgical calendar: import with preview and comparison with AELF.
- Check for new versions, which can be turned off, with the update commands.
- Automatic erasure extended to bookings entered by organ management, and an "Erase this requester" button.
- Application in French, Italian, Spanish, English, German and Dutch (machine translations, corrections welcome).

### 0.2.0-alpha.13

- [Searching songs by their lyrics](utilisation/repertoire.md), and search as you type to [merge](utilisation/repertoire.md#songs) two records.
- [Export of the repertoire](utilisation/repertoire.md#exporting): "Export everything" and collapsed filters.
- [Role assignment](utilisation/attribution.md): filters, direct choice in the grid, workload as bars, "By person" view by time slot, which replaces assigning to several services.
- [Standing assignments](utilisation/attribution.md#standing-assignments).
- [Prepare programmes](utilisation/preparer-programmes.md): Put together, List and Summary views, choice on a calendar.
- Parts of the standard programme and [positions](utilisation/offices.md#positions-depending-on-the-day) set according to the day.
- [Repetition](utilisation/offices.md#3-creating-services) of a service reworked.
- [Programmes as PDF](utilisation/programmes.md#programmes-for-a-period): filters and "My programmes".
- [Songbook record](utilisation/repertoire.md#a-songbooks-record), covers, [supplements](utilisation/repertoire.md#supplements) and [actions on several items](utilisation/repertoire.md#acting-on-several-items).
- [Linked places](utilisation/offices.md#linked-places) and [organ timeline](utilisation/orgues.md#timeline-by-organ).
- [Directory](utilisation/annuaire.md): each line opens a record.
- [Guests](utilisation/exterieurs.md#deleting-a-record): a single "Delete" button.
- [Settings](administration/reglages.md) regrouped.
- [Creating a service](utilisation/offices.md#3-creating-services): time left empty, and a one-year series when "Until" is empty.
- Standard programme: [no Gloria on 2 November, and a box for the Octave of Easter](utilisation/repertoire.md#days-of-a-part-of-the-service).
- [Role assignment](utilisation/attribution.md): "By person" view by time slot, workload as bars only, page removed from the menu.
- [Prepare programmes](utilisation/preparer-programmes.md): copy to similar services that day, score in a window, one-week summary with grouping, reused score counted as entered.
- [Publishing the planning](utilisation/offices.md#4-publishing): box to publish the finished programmes too.
- [Default score](utilisation/repertoire.md#default-score), "Ordinary of the Mass" field, supplements removed from the list, covers and archived songs (optional) in the export.
- [Organs](utilisation/orgues.md#overlaps): warning when an occupied place already has an organ booked.
- [Guests](utilisation/exterieurs.md#deleting-a-record): "Release" button before deletion.
- ["Forget my devices"](administration/double-authentification.md) also removes connected assistants.
- "Run the setup assistant again" card in the settings.
- [Connected assistants (MCP)](administration/assistants.md): available in stable versions too, off by default, reserved for administrators.

### 0.2.0-alpha.12

- [Role assignment](utilisation/attribution.md) screen, as a grid or by person, with alerts and grouped sending of notices.
- [Prepare programmes](utilisation/preparer-programmes.md) page: three views, whole Mass setting, meeting notes, grouped publication.
- New installations: the application no longer has [administration rights on the database](installation/docker-compose.md#database-accounts).
- [Before installing](installation/avant-d-installer.md) page.
- ["Sung recently" and "Well known"](utilisation/preparer-programmes.md#putting-a-programme-together) thresholds adjustable in Settings › Repertoire (8 weeks and 5 times by default).
- [Change of e-mail address](administration/double-authentification.md#change-of-e-mail-address): a notice goes to the old address, except when an administrator changes another person's.
- [Readings](utilisation/programmes.md#aelf-readings): at First Vespers, the header reads "First Vespers:" followed by the name of the following day.
- Faster pages.

### 0.2.0-alpha.11

- ["Ordinary of the Mass"](utilisation/repertoire.md#ordinary-of-the-mass) field on songs.
- [Words](utilisation/repertoire.md#words) in bold and italics; better extraction from scores.
- [Song sheet](utilisation/programmes.md#song-sheet) with the words, setting on by default.
- Grouped list of songs; category, sorting and grouping of songbooks.
- [Custom songbooks](utilisation/repertoire.md#custom-songbooks), as a simple PDF or for booklet printing.
- Editable [programme header](utilisation/programmes.md#pdf-header), and [programmes for a period](utilisation/programmes.md#programmes-for-a-period) in one PDF.
- [Settings](administration/reglages.md) arranged in cards, with search.
- [Installation](installation/docker-compose.md) one question per screen, with restoring a backup.
- [Setup assistant](administration/reglages.md#setup-assistant).

### 0.2.0-alpha.10

- [Export of the repertoire](utilisation/repertoire.md#exporting) with filters; import with preview, history and deletion of an import.
- Month planning: selecting several services to [assign or delete](utilisation/affecter.md), and assignment to a whole series.
- E-mail server: certificate of an internal authority, and "Test the connection".
- [MCP connector for assistants](administration/assistants.md), reserved for administrators.

Before updating, read [Moving from 0.1 to 0.2.0](installation/mise-a-jour.md).

*Automatic translation, corrections welcome.*
