# Preparing services

First create the places, service types and roles, then the services, and publish them.

## 1. Places, service types and roles

Create the **Places**, then the types in **Service structure**, **Service types** tab. A type sets the duration, the place, the default requirements and, if the option [services in several languages](../administration/reglages.md#languages-of-services) is ticked, the languages. Its AELF office field (Mass, Office of Readings, Lauds, Terce, Sext, None, Vespers, Compline or no office) determines the texts offered by the [readings button](programmes.md#aelf-readings) on its services. Changing it does not change existing services. When creating a type, "New group" creates a group then returns to the form. What you had already typed is not kept: create the group before filling in the rest. Equivalent services (procession or eucharistic adoration) can share a type, with the service's **Title** field saying which it is.

To combine two types in use, **Transfer** moves all the services from one to the other after confirmation, without changing the teams. The emptied type can then be deleted.

**Groups** bring several types together under one tab of the planning. Add a type to a group with the group's "+" button, which also lets you create one, or by dragging it in with the mouse.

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

The repetition is either a usual one (every week, the last Sunday…) or **custom**: every x days, weeks (ticked days) or months (same day of the month, same position such as the 2nd Sunday, or the last), ending on a date or after n services.

The values of the chosen type (duration, number of people needed, standard programme) are shown as placeholder text. A value you type applies to the whole series; for the standard programme, tick at least one part of the service. In the planning, clicking an empty box opens the creation form with the date, type and time filled in.

When the option "services in several languages" is unticked, languages are neither asked for nor shown. When it is ticked, the **languages** are ticked in the list of the "+ Languages" button, which can be searched; if none is chosen, those of the type apply. Their initials follow the name of the service, for example "Mass (FR, IT)". The planning shows them only if they differ from those of the type.

## 4. Publishing

**Publish** a period. The preview lists the services concerned, the roles to be filled and the people who will be told. Before publication, services are drafts, invisible to cantors and organists, and nobody is told.

## Editing and deleting

- Editing a service in a series affects only that one, unless "Apply these changes to the following services in the series" is ticked; only the changed fields are carried over.
- Changing the date or time asks the people assigned for a new confirmation, except in automatic mode.
- Removing a position removes the person who held it. Empty positions are removed first.
- **Delete** applies, from a service, to that date, to the following ones or to the whole series; from the planning, to all the services of one or more types ("All types" button) over a period, with the list to check. Deletion is permanent.
- A type, role, place or guest that is in use cannot be deleted, but can be renamed.
- If a service is edited by two people at once, the last save wins.
