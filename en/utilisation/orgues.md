# Organs

## Occupancy

**Occupancy** shows a week, for all organs, those of one place or a single one; choose in the menu, and pick a date to show its week. The other pages are filtered in the same way: requests and clashes by organ or place and by period, problem reports by organ or place, kind and status, records by place or by search.

Every service that is not cancelled occupies all the organs of its place, even without an organist and even as a draft. An event in a [linked place](offices.md#linked-places) that occupies the organ's place counts too. People who cannot see the service read "Occupied". A service without a place occupies nothing. The time taken before and after the service can be set.

Beyond six time slots in a day, the first five are shown; the "see more" link unfolds the others and "Show less" folds them again. The boxes for services, internal bookings, public bookings and maintenance can be combined to filter by type; with none ticked, everything is shown.

### Timeline by organ

Two icon buttons change the view: "Week in columns" and "Timeline by organ". The timeline has one line per organ, grouped by place, and each place can be collapsed. The scale is **Day**, **Week** or **Month**. Services are shown as a solid line, bookings dotted, maintenance hatched. Clicking a free slot opens the booking of that organ on that date.

## Booking

Choose the organ, the day and the times; you then return to the previous page. Depending on the setting, the booking is immediate or the request waits for a reply, without holding the time slot.

Organ management books without approval, for themselves, a user, a guest or a group whose name they type. Clicking your time slot opens it to read it again, change it before it starts or cancel it; organ management can open all time slots. Changing the organ or time runs the checks of a new booking again, and a new agreement is needed if requests are subject to approval.

Without the "See who has booked an organ" permission (or "Manage organs"), only "Booked" and the kind of use are shown. Notes and contact details are visible only to organ management.

## Overlaps

The administrator chooses between three rules.

Priority service
: A time slot already taken cannot be booked. A service created or moved afterwards is accepted; the booking becomes "clashing", the person and organ management are told, and "Requests and clashes" gathers these cases.

Always block
: The service is refused too, with the list of bookings in the way. In a series, a single clash causes the whole series to be refused.

Warn only
: Everything is allowed, with a message.

When the place of the organ [occupies another](offices.md#linked-places) where an organ is already booked, the booking is accepted with a warning. People who are not signed in do not see it.

## Booking by a guest

Tick "Can book an organ" on their record (box visible to organ management). Their personal link page then lets them book and cancel, directly or after approval depending on the organ settings. They are not told of the reply by e-mail but see it on their page. A refused request remains marked "Refused" there, with any reason, until the end of the time slot requested. For a slot already taken, they see only the times ("from 09:40, until 12:15").

Their link shows their upcoming time slots with the organ's instructions. They receive no notifications: tell them about a clash or cancellation.

## Requests

### Replying

In "Requests and clashes", click "Accept" or "Refuse", with an optional reason. To grant only part of the slot, shorten the times before accepting, within the range requested. The person is told the times granted, the times requested and the reason.

If the request has an e-mail address (public form, or booking entered by organ management) and the instance sends e-mails, the reply is sent with the text set in Settings › E-mails (acceptance with the organ's instructions, shortened times, refusal), and the page confirms it. Otherwise, or if sending fails, a window reminds you of the name, e-mail and telephone so that you can tell the person. Cancelling or moving a booking works in the same way; moving a request still pending sends no e-mail and only shows this reminder.

Since the organ's instructions are attached to the e-mails, they are passed to outside people.

### Requests dealt with

Under "Requests and clashes", the collapsed blocks "Dealt with: public form" and "Dealt with: users and guests" list requests that were accepted, refused, left unanswered or that did not take place, with e-mail, telephone and reason, from the newest to the oldest (50 at most; narrow by date). The organ, "From" and "To" filters apply, and the blocks open if a date is filtered. The contact details of a refused request remain available there.

Once erasure is turned on, data is erased after the periods set in Settings › Personal data. For accepted requests, the e-mail and telephone are kept as long as the person keeps coming back. The note disappears at 3 months if they do not. The period runs from the last booking accepted with the same e-mail address, including a future booking. Capital letters in the address make no difference. These rules apply to the public form and to bookings entered by organ management under a typed name; the two are counted together for the same address. Bookings by an account, a recorded guest or for maintenance are not concerned. A request without an e-mail is handled on its own. The name, kept for 12 months, follows the same rule: as long as the person comes back before the end of the period, their old requests keep their name. As the e-mail is erased before the name, the application keeps a fingerprint of the address: a code calculated with the secret key, which links the requests without giving back the address. It is not shown anywhere and is erased with the name. If the secret key changes, or if the e-mail had already been erased before version 0.2.0, the old request is counted on its own. The detail of use, the note and the note added afterwards ("did not come", for example) are erased request by request, at 12 months at the latest, even if the person comes back. Requests that were refused, unanswered or marked as not having taken place extend no period. The e-mail typed in the form is not verified: if in doubt, check with the group before accepting. Erasing the name also removes it from linked problem reports and old notifications.

### Erasing a requester

For a requester from the public form or a name entered by organ management, the **Erase this requester** button ("Manage organs" permission) lists the bookings with the same e-mail address, all ticked. Untick those belonging to someone else: the address has not been verified. On the ticked bookings, the name, e-mail, telephone, detail of use and notes are permanently erased. The time slots remain: to free an upcoming slot or tell the person, do so first. Without an e-mail address, only the booking opened is concerned.

### Public form

Intended for visiting groups, it is turned on in Settings › Organs (off by default). Its address is then shown in "Requests and clashes", to be passed on or published on your site. The group chooses the organ, times and use, and leaves a name, an e-mail address (compulsory) and optionally a telephone number. Nothing is booked before your agreement.

The uses offered are managed in Settings › Organs, under organ purposes (add, rename, delete, reorder by dragging). "Other", always last, requires a detail. The request keeps the name chosen, even if that use is later deleted.

If the instance sends e-mails, an acknowledgement is sent at once, without repeating the text typed. An e-mail address is limited to three pending requests. The instance's contact e-mail can appear on the form and on the poster, depending on the settings.

## Problem reports

### Poster for the organ loft

On an organ's record, organ management turns on a public reporting page and prints its poster (a one-page PDF with the logo, the name of the instance, and the contact e-mail if the setting includes it) and its QR code. The person who scans it reports a problem without an account and without a photo. If the organ is booked at that moment, the page asks "Are you the booking…?" with only the time and the initials; the answer is not verified. Submissions are limited to three per organ per hour. "Change the code" makes the old poster invalid. Organ management can delete a report coming from this page.

### Follow-up

"Report" sends a problem, a need or a remark to organ management, and the author is told of each development. You can attach five photos (reduced, and without the place where they were taken) and, if the organ's stop list has been entered, specify the manuals, stops and notes. A settled matter is archived and appears only with the "Archived" filter. The "Follow-up" section of the organ's record keeps everything, sorted by status; each person sees their own reports there and organ management sees them all.

### Merge

In "Follow", "Same problem as…" attaches a report to a main report for the same organ, or detaches it. Nothing is erased; attached reports are read under the main one, share its status and their authors are told.

On the public page, if the kind and details chosen (manuals, stops, notes) resemble an open report, the question "Is it the same problem?" shows only that kind and those details, never the text, the notes or the author. If confirmed, the report is attached; otherwise it is created separately.

## Organ records

For a **new organ**, importing from the French National Organ Inventory (Inventaire national des orgues) is offered first (manual entry is collapsed), with a link to the Inventaire which opens in a new tab; if a link is entered, saving asks "Do you want to import the information from the Inventaire?". An organ that has been used cannot be deleted; **archive it** after cancelling its upcoming bookings.

### Organ inventory

The record can carry a link to [inventaire-des-orgues.fr](https://inventaire-des-orgues.fr/): paste the page address under "Edit". On the record, this link opens in a new tab. The "Import" button fills in the stop list, characteristics and history, and notes the source and date. Then correct with "Edit". A new import replaces these three texts after confirmation; information absent from the Inventaire is kept. Photos are not copied.

### Stop list

The record presents it in columns, one per manual. Stop list, characteristics and history are collapsed when the page opens; click their headings to unfold them. Type one paragraph per manual, separated by a blank line: the name of the manual, then one stop per line, for example "Montre 8". A remark goes in brackets at the end of a line. A final paragraph beginning "Accessoires:" lists the accessories, separated by commas. A text without a list of stops is shown as it is.

## Maintenance

On an organ's record, use "Add maintenance". The date determines whether it is past or planned ("Planned" is shown until it is reached), and "until" extends it over several days. Organ management thus records maintenance and its next due date, with a reminder as it approaches.

The organ builder is chosen from records (name, contact details, editable with the "Organ builders" button) or created by name alone within the maintenance entry. The subject field offers values already entered. "Block a time slot" books the organ, for one or more slots, with the same checks as a booking. Without a time slot, the maintenance appears in the occupancy view as an "All day" event that blocks nothing.

*Automatic translation, corrections welcome.*
