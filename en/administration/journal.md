# Log

The **Log** page is open to people who have the permission. Each line is one action: date, level, user, module, action, item, detail. You can search by word, filter by level (the chosen one and the more serious ones) or by module, and sort by column.

| Level | What is recorded | Default retention |
|---|---|---|
| Critical | Failed page (technical detail in `docker compose logs app`), sign-in blocked after too many wrong passwords. | 180 days |
| Warning | Also: permissions, access links, deactivated accounts, deletions, and any change to a past item (with the old value). | 90 days |
| Info | Also: publications, cancellations, settings changes, accounts created. Default level. | 30 days |
| Debug | Also: every creation, change and assignment. The log grows quickly. | 15 days |

The level is chosen in Settings, "Log and debugging". It applies only to new lines, and lower levels are not shown. Passwords, telephone numbers, reasons for absence and contacts are never copied; only the fact that they changed is noted.

Retention periods are set in the same place, in days, one per level (0: never erased), with no overall ceiling. The CNIL (the French data protection authority) recommends keeping a log for 6 months to 1 year. Expired lines are erased once a day, at the first visit. The log is stored in the database and included in backups; no file rotation is needed.

*Automatic translation, corrections welcome.*
