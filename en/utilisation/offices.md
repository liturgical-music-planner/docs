# Preparing services

First create the places, service types and roles, then the services, and publish them.

## 1. Places, service types and roles

Create the **Places**, then the types in **Service structure**, **Service types** tab. A type sets the duration, the place, the default requirements and, if the option [services in several languages](../administration/reglages.md#languages-of-services) is ticked, the languages. Its AELF office field (Mass, Office of Readings, Lauds, Terce, Sext, None, Vespers, Compline or no office) determines the texts offered by the [readings button](programmes.md#aelf-readings) on its services. Changing it does not change existing services. When creating a type, "New group" creates a group then returns to the form. What you had already typed is not kept: create the group before filling in the rest. Equivalent services (procession or eucharistic adoration) can share a type, with the service's **Title** field saying which it is.

To combine two types in use, **Transfer** moves all the services from one to the other after confirmation, without changing the teams. The emptied type can then be deleted.

**Groups** bring several types together under one tab of the planning. Add a type to a group with the group's "+" button, which also lets you create one, or by dragging it in with the mouse.

### Positions depending on the day

On a service type's record, **Depending on the day**, under each number of people, keeps that number for certain days: "Sundays", "Sundays and solemnities", "Sundays, solemnities and feasts" or "Weekdays (except solemnities and feasts)". You can also exclude Advent or Lent, and give the **number on other days**. For example: one organist on Sundays, none on weekdays.

"Except during Advent" and "Except during Lent" apply to neither solemnities nor feasts. Holy Week counts with Lent.

The same choices exist for the [parts of the standard programme](repertoire.md#parts-of-the-service-seasons-and-standard-programmes).

The **Roles** page lists the skills (organist, cantor…). Their order is the display order and is changed with the handle or the keyboard arrows. On a small screen, the edit, transfer and delete buttons show only their icon. The first two roles remain visible when space runs short in the month planning. A new instance contains only the "Mass" type and the "Song leader" and "Organist" roles.

## 2. Giving people roles

Tick each person's roles in Users or Guests. Without a role, nobody is offered for assignment.

A role can include others. If "choir director" includes "cantor", a director is offered for cantor positions, but a cantor is not offered to direct unless that role is ticked.

### Roles given by permission templates

A template's "Roles given" field lists the roles it brings (by default, the "Organist" template carries the role of the same name). Assigning the template to an account gives it those roles, which are needed in order to volunteer. If an account has permission to volunteer without having the role, the service page says so.

Removing the template removes only the roles it had given and that no other template on the account carries. A role ticked by hand remains, and unticking by hand a role given by a template detaches it.

Changing a template that is in use asks whether to apply it to the users concerned. The list, collapsed, has one box per person; those whose permissions have been customised by hand are flagged and unticked. "Save and apply to the" selected users carries over to them only the changes (permissions and roles). "Save without changing users" affects only future assignments of the template. To abandon a template in use, **Transfer** moves the people, roles and service types to another, then deletes it.

## 3. Creating services

**New service** creates a single or repeated service, over one year at most. Each date is an independent service.

Under **Repetition**, choose:

- **Once**;
- **Some days**: tick the days of the week, or use "All" or "Week" (Monday to Saturday). "Every" spaces out the weeks;
- **Every month**: the same day of the month, the same day of the week (the 2nd Sunday) or the last one.

The series stops at the "Until" date or after the number of services given. If "Until" is empty, the date used is one year after the first. The application shows the number of services that will be created and the parts of the programme planned only on some days.

A single series is enough for a daily Mass: the programme and positions of each date follow the type's settings for that day.

In a series of Masses, no service is created on Good Friday or Holy Saturday, unless you tick the day.

[Standing assignments](attribution.md#standing-assignments) fill the empty positions of new services.

The values of the chosen type (duration, number of people needed, standard programme) are shown as placeholder text. A value you type applies to the whole series; for the standard programme, tick at least one part of the service. The time is never suggested: type it. In the planning, the "+" of a box opens the creation form with the date and type filled in.

When the option "services in several languages" is unticked, languages are neither asked for nor shown. When it is ticked, the **languages** are ticked in the list of the "+ Languages" button, which can be searched; if none is chosen, those of the type apply. Their initials follow the name of the service, for example "Mass (FR, IT)". The planning shows them only if they differ from those of the type.

## Linked places

On a place's record, **an event here also occupies** names the places taken at the same time, for example a chapel open onto the nave. The link works one way only: for the reverse, tick it on the other place too. Links do not chain: if A occupies B and B occupies C, A does not occupy C.

When a service is created, moved or reinstated while another occupies the same place or a linked place at the same time, the application warns without blocking. [Organs](orgues.md#occupancy) take these links into account.

## 4. Publishing

**Publish** a period. The preview lists the services concerned, the roles to be filled and the people who will be told. Before publication, services are drafts, invisible to cantors and organists, and nobody is told.

When some programmes of the period are finished (every part filled) but still drafts, the box "Also publish … finished programmes" appears. It is unticked. It counts only the programmes you can put together, including those of services already published. It applies to the whole period chosen.


## Editing and deleting

- Editing a service in a series affects only that one, unless "Apply these changes to the following services in the series" is ticked; only the changed fields are carried over.
- Changing the date or time asks the people assigned for a new confirmation, except in automatic mode.
- Removing a position removes the person who held it. Empty positions are removed first.
- **Delete** applies, from a service, to that date, to the following ones or to the whole series; from the planning, to all the services of one or more types ("All types" button) over a period, with the list to check. Deletion is permanent.
- A type, role, place or guest that is in use cannot be deleted, but can be renamed.
- If a service is edited by two people at once, the last save wins.

*Automatic translation, corrections welcome.*
