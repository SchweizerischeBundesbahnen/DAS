---
title: 1.1 Requirements Overview
cascade:
  type: docs
---

## What is the Driver Advisory System (DAS)?

DAS shows engine drivers the timetable and driving information for their train on a tablet. It
does not replace the driver machine interface (DMI) or line-side signals.

Driver Advisory System is the term that [UIC IRS 90940:Ed3](https://uic.org/com/enews/article/3rd-edition-of-the-sfera-protocol-available-now-including-all-on-board-devices) uses.
SFERA divides a DAS into an on-board part, DAS-OB, and a trackside part, DAS-TS.
Since this project builds only the on-board part, we simplify to using the term DAS alone.

Railway undertakings (RU) can use DAS on networks where the infrastructure manager (IM) provides
journey data through the SFERA protocol specified in UIC IRS 90940.
In Switzerland, the trackside system from the IM is called TMS-VAD. TMS-VAD computes the driving advice,
and DAS displays it unchanged.

## Functional requirements

The DAS-Client exchanges journey profiles, segment profiles and train characteristics with TMS-VAD
over SFERA protocol on MQTT. It then displays the journey for a train number and date.
This includes operational points, speeds per train and brake series, slow zones, curves, level crossings,
radio channels, the current position, punctuality and the driving advice from TMS-VAD (recommended speeds due to current operational situation).

In addition to the UIC standard, the DAS-Client shows RU specific and driver's personal notes and brake sheet information.
It warns the driver before a closed signal, using motion sensor and GPS.

The DAS-Backend fetches segment profiles and train characteristics from TMS-VAD
in advance. The DAS-Client stores them locally for offline use.

The DAS-Admin-Tool is a web application. Railway undertakings use it to manage RU-specific notes, links, features
and bank holidays. Furthermore, supported app versions and railway undertakings per participating tenant can be configured.

## Next

Dive right into the following section to get started:

{{< cards >}}
{{< card link="01_introduction" title="Context 1" icon="document-text" subtitle="Start with ..." >}}
{{< /cards >}}

{{< list-files dir="public/usecases" regexp=".pdf$" >}}
