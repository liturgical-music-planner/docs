# Connected assistants (MCP)

The connector lets an artificial intelligence assistant, such as Claude or ChatGPT, consult the application and, if you allow it, change it. It uses the MCP protocol (*Model Context Protocol*), which is used to plug an assistant into an application.

```{warning}
The connector passes data to an outside service and can allow it to be changed. Make a [backup](../installation/sauvegardes.md) before allowing writing.

- The assistant reads everything the account that authorises it can see, names included. What it reads goes to its publisher, under the publisher's terms.
- It can make mistakes, or follow an instruction hidden in a text.
- With writing, it can change or delete many items in a few seconds.
```

The connector is also available in stable versions. It is off by default and reserved for administrators.

## Enabling

1. Open Settings › **Connected assistants (MCP)**.
2. Tick "Enable the connector for assistants (MCP)".
3. Writing is set separately, with "Allow assistants to write". Leave it unticked for an assistant that only reads.
4. Save. The page shows the **Address to give to the assistant**: it is your instance's address followed by `/mcp`.

## Connecting Claude or ChatGPT

1. In the assistant, add an MCP connector and paste the address. Where this setting is depends on the assistant and your subscription: see its documentation.
2. The assistant opens your application. Sign in with an administrator account.
3. The **Authorise an assistant** page shows the name of the application asking for access and the return address. This name is given by the application itself and is not verified. Accept only if you have just started this request.
4. If the assistant also asks to write, the "Also allow writing" box appears. It is unticked. Writing is possible only if it is also allowed in the settings.
5. Click "Authorise".

The application uses OAuth: you copy neither a password nor a token into the assistant.

An online assistant must be able to reach your instance over the Internet. Access is refused while the account still has to turn on compulsory two-factor authentication or accept the use of its data.

## What the assistant can do

It acts in the name of the account that authorised it, with that account's permissions. To create a series of services, it must give an end date or a number of services.

| Area | Reading | With writing |
|---|---|---|
| Repertoire | Search for and view songs. | Create, change, archive, delete a song. |
| Songbooks | View songbooks and their contents, read the pages of the PDF. | Create, change, delete a songbook; complete and correct its contents. |
| Planning | View services, positions, volunteers; suggest people; show the preview of an assignment or deletion. | Create, change, cancel, publish, delete services; assign; answer a volunteer. |
| Programmes | View a programme, suggest songs, list offered scores. | Put together and publish a programme; answer an offered score. |
| Organs | View organs, bookings and requests. | Book, change, cancel; answer a request. |

The people concerned are told as when you act in the application. Publishing services cannot be undone. After an assistant answers an organ request, no e-mail is sent: tell a requester without an account yourself.

## What it cannot do

- Send a PDF file: scores and songbooks are uploaded in the application.
- Manage accounts, roles or settings.
- Export or import the repertoire.

## Entering the contents of a songbook

1. In the application, create the songbook or open it, then "Edit" to upload its PDF.
2. Authorise the assistant with writing.
3. Ask it to complete the contents of this songbook. It reads the pages in groups of 4 at most and adds the lines in batches of 30 at most.
4. Check the contents. The text of a scanned page is recognised automatically and may contain errors. The page numbers in the contents are those of the PDF, not the printed numbers.

## Removing access

- **My profile › Authorised assistants**: "Remove access". Each administrator sees their own.
- Changing password or clicking "[Forget my devices](double-authentification.md)" removes all the account's assistants. So does deactivating the account or removing its administrator status.
- Unticking "Enable the connector" removes everyone's authorisations.
- After a [restore](../installation/sauvegardes.md), assistants must be authorised again.

Authorisations, removals and each write are recorded in the [log](journal.md).

*Automatic translation, corrections welcome.*
