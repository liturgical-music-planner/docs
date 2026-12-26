# Two-factor authentication

Each user can turn it on in **My profile › Two-factor authentication**.

## Methods

After the password, a code is asked for. It comes from a code generator app (QR code or key) or is sent by e-mail, if the instance sends e-mails. One, the other or both can be active, and a single code is enough to sign in. If the app is active, no e-mail is sent automatically; the "Receive a code by e-mail" button sends one when e-mail is also active.

The e-mail also contains a link, to be opened in the same browser. At sign-in, it fills in the code in advance. When you are adding this method, it leads to a screen that confirms nothing until you click "Enter the application", with a box so that no code is asked for on this device for 30 days.

## Adding, removing, replacing

Each method is added and removed separately, and the app can be replaced (new phone). Adding, removing, replacing and regenerating codes ask for the current password. Removing the last method turns two-factor authentication off, unless it is compulsory.

Each method shows the date since which it has been active, except those activated before dates were recorded. The app can be given an optional name (40 characters), which can be changed on this page and is erased when it is removed or the phone is changed.

At each activation, addition, removal, replacement, regeneration of codes or removal by an administrator, the person receives a warning e-mail with no code or secret, if the instance sends e-mails. Activating, adding or replacing a method, and "Forget my devices", close the person's other sessions; the current session stays open.

## Recovery codes and remembered devices

- The security kit contains ten single-use recovery codes, shown only once, at activation or regeneration. Print them. The "Copy" button copies one code per line and nothing else; the codes are not numbered.
- At sign-in, "I do not have access to this method" offers the other active method, then the recovery codes, which are not mentioned anywhere before that.
- The "Remember this device for 30 days" box means no code is asked for during 30 days. "Forget my devices" cancels this and closes the other sessions, as does any change of password or addition of a method. This button also removes the [connected assistants](assistants.md) from the account.

## Making it compulsory

This is set in Settings › Security (nobody, administrators, everyone). The people concerned see a reminder for 14 days from the first page they view, after which only the activation page is accessible. Guests are not concerned.

An administrator subject to the requirement must have the app and cannot remove it. E-mail alone is not enough, but can be added to it: an administrator who has only e-mail still signs in with an e-mailed code, then, once the period has passed, can reach only the page for adding the app. For other accounts, either method is enough. Where there is no requirement, an administrator may choose.

## Change of e-mail address

Changing the address of an account that receives its codes by e-mail also requires the "Assign permissions" permission. To change your own, first remove the e-mail method, after adding the app if e-mail is your only method.

After a change of address, a notice is sent to the old address, if the instance sends e-mails. There is none when an administrator changes another person's address.

## Lock-out and recovery

- After 10 wrong codes, the account is blocked for 5 minutes, whatever the session. The block is recorded in the log.
- After 30 refused codes in 24 hours, the account is blocked for 24 hours. The person receives an e-mail at the first block. "Forgotten password" (new password) lifts the block.
- If the person can no longer access their account, an administrator ("Assign permissions" permission) clicks "Remove two-factor authentication" in Users, then sends a new access link.
- For the last administrator, run the following command on the server, which also makes the account an administrator: `docker compose exec app python manage.py create_admin adresse --remove-two-factor`.

*Automatic translation, corrections welcome.*
