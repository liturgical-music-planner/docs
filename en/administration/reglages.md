# Instance settings

The **Settings** page shows one card per section. "Overview" comes first. The other cards are grouped: Application, Modules, People and data, Sending, Maintenance. Administrators also have the "Run the setup assistant again" card, at the top.

Click a card to open its page. The settings search field finds a section or a setting by its name or related words and leads to its page.

Each section has its own permission: you can entrust "Identity" to someone without opening the rest to them. "Language and calendar", "People and confirmations", "E-mails", "Personal data", "Security", "Log and debugging" and "New versions" share the same permission. Administrators also have "Overview", "[Setup assistant](#setup-assistant)", "E-mail server" and "Backups".

| Section | Contents |
|---|---|
| Identity | Name, department name, logo, tab icon, top of the menu, top of the sign-in page (different if needed), colours. |
| Language and calendar | Language of the application, first day of the week for new accounts, time zone, languages of services, AELF region and calendar comparison. |
| People and confirmations | Order of people's names (last or first name), "Write to", actions that ask for confirmation. |
| Planning | Assignment mode, several roles per person, workload rules, urgency and reminder periods, lifetime of guests' links (90 days by default). |
| Repertoire | Keeping the last score of a song already sung, maximum size of a PDF (500 MB by default, 1,000 at most), format of the song sheet (A4 landscape folded as a booklet by default, A4 or A5 portrait), lyrics printed on the song sheet (on by default), import of reading references, warning to the team when a programme returns to draft, contents of the cover page, [programme header](../utilisation/programmes.md#pdf-header), [cover page of custom songbooks](../utilisation/repertoire.md#cover-page). |
| Organs | Direct booking or booking subject to approval (set separately for users and guests), overlaps, time taken before and after a service (20 and 0 minutes by default), notice period for maintenance reminders (30 days). |
| E-mails | Layout, footer, texts and sending of e-mails. |
| Personal data | Legal pages, consent, retention periods. |
| Security | Compulsory two-factor authentication. |
| Log and debugging | Log level, retention period for each level, debugging copy of e-mails. |
| New versions | Check for new versions and versions announced. |

Only an administrator can change the language of the application, the time zone, compulsory two-factor authentication and the new-version settings.

## Setup assistant

The setup assistant asks questions one by one, then prepares the settings and part of the content. It is reserved for administrators. Open it with the "Run the setup assistant again" card in the Settings, or at the end of [installation](../installation/docker-compose.md). You can run it again at any time.

The questions cover:

- the name, logo and colour;
- places, roles, usual services and the number of people at each service;
- assignments, workload limits, reminders, guests and minors;
- preparation of songs, organs and the liturgical calendar;
- the e-mail server and backups;
- the contact for personal data, retention periods and legal notices.

"Skip" leaves a question unanswered. "Previous" goes back to the question before. "Start" starts again without the previous answers.

The last screen lists the changes. **Nothing is saved before "Apply"**, except the e-mail server and backups: these two screens lead to their settings page, where saving is immediate.

The assistant deletes nothing. Places and roles can be renamed or added.

The usual services create the service types that are missing. The planning is prepared only if you ask for it with "Also prepare the planning": 4, 13, 26 or 52 weeks, as drafts. Services already there are not duplicated.

Retention periods erase nothing until erasure is confirmed in Settings › Personal data.

## Identity

The logo is a PNG, JPEG or WebP image of 1 MB at most, visible from the sign-in page. It is stored with the uploaded files and not in the database; [backups](../installation/sauvegardes.md) include it.

The tab icon, shown by the browser next to the page title, can be replaced by a PNG, JPEG or WebP image of 1 MB at most, preferably square. SVG and .ico files are refused. "Return to the default icon" removes it. The application icon on a phone's home screen does not change.

The "Name / department" field is shown above the name of the organisation ("Department // Organisation") in the menu, the e-mails and the PDFs. It is empty by default.

## People and confirmations

Leaving a page with an unsaved change asks for confirmation, throughout the application. Closing the tab and going back show the browser's question. "Cancel" in a form discards without confirmation.

An action whose confirmation box is unticked runs as soon as you click. Some deletions always ask for confirmation: clearing a team, deleting several dates of a series, the services of a type, a score, a songbook or a line of its contents.

## Language and calendar

The time zone applies to the times displayed and sent by e-mail. After a change, services already entered are shown shifted.

Each person can change the first day of their week (Monday or Sunday) in their profile.

### Language of the application

The application exists in French, Italian, Spanish, English, German and Dutch. The administrator chooses the "Language of the application" in the installation wizard, at the "Organisation" step, then in Settings › Language and calendar. Each person can choose a different one in [My profile](../utilisation/menu.md).

Pages opened without signing in, including private links, follow the language of the browser. If the application does not have it, they use the language set by the administrator. Notifications and e-mails are sent in the recipient's language.

At installation, the parts of the service, roles, service types, permission templates and calendar are created in the chosen language. Changing language later does not rename them. An instance already installed keeps its names.

The AELF texts remain in French. The translations are automatic; corrections are welcome.

### Languages of services

The box "services in several languages" lets you choose the languages of each service and each service type. When unticked (as on a new installation), languages are neither asked for nor shown, and each new service receives the "Language of services" chosen below. Languages already recorded are kept. When you tick the box, service types with no language receive that language. The repertoire is not concerned. After an update, the box is ticked.

### AELF

The **AELF calendar region** (France by default) is used for the [readings](../utilisation/programmes.md#aelf-readings) and the [liturgical calendar](../utilisation/calendrier-liturgique.md#compare-with-aelf). The daily comparison of the calendar with AELF is ticked by default.

## Security

Two-factor authentication can be optional or compulsory. See [Two-factor authentication](double-authentification.md).

## New versions

Once a day the application checks, in the public list of versions on GitHub, whether a new version has been released, without sending any data from the instance. Untick "check every day whether a new version has been released" to stop it.

"Versions announced" (Stable, Beta or Alpha) only changes the versions announced and the commands to copy in the overview. Nothing installs itself. Beta and alpha are for testing.

## Planning

### Assignment mode

| Mode | How it works |
|---|---|
| Automatic | The person assigned is considered to be attending. |
| To confirm | They reply from the home page or the service page. |
| Volunteering | They volunteer and a manager chooses. |

With volunteering, a manager can also assign someone who has not volunteered; that person must then confirm. On each offer (service page, or the "Pending offers" card on the home page), **Accept** assigns the person, as confirmed, and tells them. **Refuse** removes the offer without telling them. After a change of mode, offers already made remain and can be accepted, refused or withdrawn, but none can be added outside volunteering.

Changing mode does not alter existing assignments. After switching to automatic assignment, replies still awaited remain so, and new assignments are confirmed immediately.

### Urgent matters and reminders

Three periods, in days before the service, define what is urgent: roles to be filled (7), drafts (14), replies awaited (3). A value of 0 turns the alert off. The home page shows urgent items in red. If the option is ticked, a notification is also sent, only once per service, to the managers for roles and drafts and to the person for their reply. It is generated at the first visit of the day, whoever the visitor is.

## E-mails

The "Change the general settings" permission is required. All e-mails (the six organ e-mails and the account e-mails: access link, forgotten password, verification code, two-factor authentication warning) use the same HTML layout, with a text version. If the layout fails, the e-mail is sent as plain text and the incident is noted in the logs, without any link, code or address.

Account e-mails have no editable text and are always sent. Their button opens the link, which is also written out below and in the text version.

### Layout

The common settings are the accent colour (empty: that of the instance), the background, the position and size of the logo (or no logo), the width, the button style (filled or outlined, rounded or not) and one colour per organ e-mail (by default: accepted in green, changed in orange, refused or cancelled in red). This colour is that of the rule beside the summary; the top rule keeps the accent colour. The text remains readable on the colour and the status is always written out in words. "Restore the original layout" erases, after confirmation, these settings and the footer, but not the texts.

The footer (empty by default) contains a short text and up to five links (label, https, http or mailto address, optional image). Everything is shown as text, never as HTML.

The image library, reached through a link on this page, accepts PNG, JPEG and GIF files of 2 MB and 4,000 pixels at most, checked against their content (never SVG) and rewritten as PNG of 600 pixels at most. An image used by the footer cannot be deleted. Images are attached to the e-mail, never loaded from an outside address, and like the logo are included in backups.

### Preview and test

"Preview", available for each e-mail and for an account e-mail, shows what you are typing without saving it, in an isolated frame (no scripts, images as `data:`, strict security header). "Send me a test" sends what you have typed, with sample data, only to the address of the signed-in account (5 tests per 10 minutes). This button is absent if the instance does not send e-mails.

### Actions

A module's e-mails are set in a collapsed group for each module (at present: Organs).

- "Send this e-mail": if unticked, nothing is sent and no template is attached, and organ management is asked to tell the person themselves.
- "Ask for confirmation before sending" (accepted, shortened, refused): after "Accept" or "Refuse", a page offers, without showing the message and even without JavaScript, "Decide and send the e-mail", "Decide without sending" (organ management is asked to tell the person themselves) or "Cancel" (nothing is decided).

By default, everything is sent without confirmation.

### Free HTML

The "Write the free HTML of e-mails" permission, given to administrators only, is required. Without it, the field is neither shown nor editable: any value submitted is ignored and restoring the layout keeps the free HTML.

The HTML replaces the visual layout and footer of all e-mails. The `{contenu}` marker receives the text of the e-mail with its boxes and button. It must appear exactly once, in a text and not in an attribute.

The HTML is checked when saved (`verifier_html`, standard library):

- 20,000 characters at most;
- allowed tags: tables, div, span, p, br, hr, a, b, strong, i, em, u, small, center, h1 to h4, lists;
- allowed attributes: style, class, table layout, `href` in https, http or mailto;
- refused: script, iframe, object, embed, form, style, link, meta, base, img (no images), `on…` handlers, `javascript:` and `data:`, `url(` in a style, comments, malformed tags.

The check is repeated at each sending. If the HTML is invalid or fails to render, the e-mail is sent with the visual layout (the failure is noted in the logs), then as plain text only if that fails too. The isolated preview reflects the free HTML, with the same security header. Each change is recorded in the log.

## E-mail server

Reserved for administrators. Without a server, no e-mail is sent.

| Field | Contents |
|---|---|
| Server | Name of the SMTP server. Empty: nothing is sent. |
| Port | 587 by default. 465 uses SSL; on other ports, TLS is turned on when a user name or a certificate authority is given. |
| User name | Optional. |
| Password | Encrypted in the database, never shown again. Empty: the saved password is kept. If the server or port changes, you must type it again or erase it. |
| Sender | An address, or `Name <address>`. Empty: the user name, otherwise `webmaster@localhost`. |
| Certificate authority | Optional, in PEM format. See below. |

Fill in **Certificate authority** only if an internal authority issued the server's certificate. Paste that authority's certificate, from `-----BEGIN CERTIFICATE-----` to `-----END CERTIFICATE-----`, without a private key. It is added to the usual authorities, for e-mails only. The connection is then always encrypted, even without a user name.

"Test the connection" checks, with what you have typed, the connection, the authentication and whether the server accepts the sender and your address. No message is sent. "Send a test" sends an e-mail to the address of the signed-in account. These two buttons save nothing and share the test limit of "Test sending". All three actions ask for the account password.

## Log and debugging

See [Log](journal.md) for the levels and retention.

### Debugging copy

This setting (Settings › Log and debugging) requires the "Set the debugging copy of e-mails" permission, given to administrators only. The address given receives a blind copy of organ e-mails, never of account e-mails (codes, access links, forgotten password). It is empty by default. A banner in the settings indicates the copy; each change of address and each copy are recorded in the log.

## Overview

Reserved for administrators, this is the first card of the Settings. It lists the security and configuration warnings, from the most to the least serious (error, warning, information): debugging, secret key and database password, HTTPS, public address and proxies, e-mails, two-factor authentication and number of administrators, backups and `pg_dump`, migrations, file folder and disk space, automatic data erasure. Only the problems detected are shown, and each has its own [explanation page](../verifications/index.md).

The part about the application version shows the installed version. If a newer one exists, it shows what is new in it and the commands to copy in order to [update](../installation/mise-a-jour.md). The application never updates itself. Alpha and beta versions are offered only to an instance that already uses one.

"Test sending" sends a test e-mail to the signed-in administrator and tests the backup locations (5 tests per 10 minutes). Simply displaying the page contacts no service.

## Connected assistants (MCP)

Page reserved for administrators, under Maintenance. It enables the [connector for assistants](assistants.md), off by default.

## Backups

Reserved for administrators. Here you add one or more locations (server folder, Nextcloud, WebDAV), each tested before it is saved, then the passphrase. The frequency is shared; retention is set for each location. See [Backups and restoring](../installation/sauvegardes.md).

The passphrase is not kept. Without it, the backups cannot be read: write it down somewhere other than the server and keep `.env` as well. Each step asks for the account password again. Regenerating the passphrase erases all the old backups as soon as a new one has succeeded.

For each location the page shows the last success, the last failure and the list of backups, as well as the "Back up now" button. The backup runs in the background: refresh the page. Administrators see a banner while nothing is configured, after a failure, or when the last success is older than the frequency plus one day. A failure also sends them a notification and, if the instance sends e-mails, an e-mail. [Restoring](../installation/sauvegardes.md) is done from the command line.

*Automatic translation, corrections welcome.*
