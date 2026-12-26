# Before installing

Liturgical Music Planner, or LMP, is a free web application for planning liturgical music: services, repertoire and scores, organs, directory. It is installed on a server. This page helps you decide whether you can do it.

## Try it first

The demo is at this address: <https://demo.liturgicalmusicplanner.org>. There is nothing to install.

- The sign-in page shows invented accounts.
- The demo is for viewing only. Nothing in it can be changed.
- The data is reset every night at 3 a.m., Paris time.

## Who can install it

In general, installation requires typing commands on a server. If you have never done this, ask for help: a volunteer who manages servers, an IT specialist or the diocesan IT department.

The person who uses the application need not be the one who installs it.

The person installing must know how to:

- connect to the server remotely and run commands;
- set up the domain name and network ports;
- put on the server the two files prepared by the [generator](https://setup.liturgicalmusicplanner.org/).

Some [hosting providers](hebergeurs.md) allow installation without a command line. These procedures have not been tested with LMP.

## What you need

- A server, that is a computer that is always on.
- A domain name, that is the address of the site, for access from the Internet.
- An account for sending e-mails. It is optional but recommended.
- Online storage for backups, away from the server. It is optional.

The technical details are in the [prerequisites](prerequis.md).

### Memory and disk

The application and its database use about 200 MB of memory at rest. Use under heavy load has not been measured. Allow 2 GB of memory.

The Docker images, that is the software files, take about 1 GB of disk. Scores come on top. Allow 20 GB of disk.

## Cost and time

The software is free of charge, under the AGPL-3.0 licence. The prices below were noted on 25 December 2026. Check them before ordering.

| Expense | Indicative price |
| --- | --- |
| Small server | about €5 to €12 a month, depending on the provider, commitment and VAT |
| `.fr` domain name | about €10 a year |

Depending on the provider, sending e-mails may also be charged for.

The duration of an installation and the monthly maintenance time have not yet been measured.

## After installation

Someone has to look after the application over time.

- Set up [backups](sauvegardes.md). They are encrypted with a passphrase. Without this passphrase, they cannot be read.
- Keep the passphrase and the settings file `.env` away from the server.
- Do the [updates](mise-a-jour.md), after a backup.
- [Restore](sauvegardes.md#restore) in case of failure.
- Reserve access to the server for trusted people. This access gives all rights over the application.

## Personal data

The application records names and addresses. The GDPR, the European regulation on personal data, applies. This part is not legal advice.

Before opening the application to people:

1. Find out with the diocese who is the data controller. Ask whether there is a data protection officer (DPO). One is compulsory mainly for public bodies and large-scale processing.
2. Enter the file in the [record of processing activities](https://www.cnil.fr/fr/RGPD-le-registre-des-activites-de-traitement).
3. Inform the people concerned. The CNIL, the French data protection authority, gives [examples of information notices](https://www.cnil.fr/fr/passer-laction/rgpd-exemples-de-mentions-dinformation).
4. Choose the legal basis, that is the reason that allows this data to be recorded.
5. Treat as sensitive any data that may reveal religion.
6. Check that a processor agreement binds you to the hosting provider (Article 28 of the GDPR). It is often part of its terms.
7. For minors, obtain the parents' consent and enter the minimum. See the [CNIL recommendation on parental consent](https://www.cnil.fr/fr/recommandation-4-rechercher-le-consentement-dun-parent-pour-les-mineurs-de-moins-de-15-ans).

The application lets you write the "Legal notice", "Personal data" and "Cookies" pages (see [Information and consent](../administration/information-et-accord.md)). It also lets you set retention periods and anonymise an account. Automatic erasure must be turned on in the settings.

## If you cannot install it

Try the demo to see whether the application suits you. Then look for a person or service willing to host it for you.

*Automatic translation, corrections welcome.*
