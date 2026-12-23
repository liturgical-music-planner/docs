# Backup problem

Severity: warning.

## What this means

The title of the warning says which case applies:

- backups are not set up (location or passphrase missing);
- the instance has been restored and sending is suspended: [resume it](../installation/sauvegardes.md#resume-sending), or remove the locations if this is a test copy;
- the last backup failed;
- the last success is older than the set frequency, with one day's margin.

## How to fix it

Open Settings › Backups: finish the setup, or read the failure message, correct the cause and use "Back up now". See [Backups and restoring](../installation/sauvegardes.md).
