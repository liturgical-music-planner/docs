# Who does what

A permission template is a pattern of permissions and roles. Each account has its own permissions: assigning a template copies them to the account and keeps the link to it; they can then be extended or restricted person by person. Changing a template changes no account unless you explicitly ask for it (see below).

## Last name and first name

They are compulsory. The installation wizard asks the first administrator for them. An account created by `create_admin` without the `--first-name` and `--last-name` options has empty fields and must fill them in at sign-in before reaching anything else. The same applies if the last name or first name is still "Nom" or "Prénom". Only signing out, two-factor authentication and the logo remain accessible.

## Administrator

The "Administrator: all permissions" box on the Permissions page gives the whole list of permissions, whatever the account's own permissions. Only an administrator can appoint another, or view and change an administrator's permissions. The last active administrator can be neither removed nor deactivated. Permissions can still be given one by one to other accounts.

The two-factor authentication requirement for "administrators" applies only to accounts that have this box ticked, and only an administrator can change the setting "two-factor authentication required for". Appointing an administrator makes the access links already sent to that account expire.

## Assigning permissions

On a person's **Permissions** page, the ticked boxes are their permissions. Choosing a template ticks the permissions it gives; nothing is saved until you click "Save". "Added" and "removed" show a difference from their templates, and a later change to a template does not change the account. "Tick all" works on one category or on everything.

| Starting template | What it allows |
|---|---|
| Technical administrator | Accounts, log, instance settings. |
| Director of music | Everything except the instance settings. |
| Organist, Cantor | View the published planning, volunteer, view scores. The organist can also view and book organs, and report a problem. |
| Organ management | Organ records, bookings, requests, maintenance, problem reports. |

With no permissions at all, a person sees their home page, their notifications, their absences and the published services to which they are assigned.
