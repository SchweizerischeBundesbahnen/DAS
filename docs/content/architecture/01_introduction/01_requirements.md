---
title: 1.1 Requirements Overview
cascade:
  type: docs
---

## What is the Driver Advisory System (DAS)?

DAS shows train drivers the timetable and driving information for their train on a tablet. It does not replace the driver machine interface (DMI) or the lineside signals.

The term "Driver Advisory System" comes from UIC IRS 90940 (see also [Normative Scope](docs/content/architecture/02_constraints/04_normative_scope.md)). SFERA splits a DAS into an on-board part, DAS-OB, and a trackside part, DAS-TS. This project builds only the on-board part, so we call it DAS.

Railway undertakings (RUs) can use DAS on networks where the infrastructure manager (IM) provides journey data over SFERA, the protocol that UIC IRS 90940 specifies. In Switzerland, the IM's trackside system is TMS-VAD. TMS-VAD computes the driving advice, and DAS displays it unchanged.


## Functional requirements

The DAS-Client exchanges journey profiles, segment profiles and train characteristics with TMS-VAD over SFERA on MQTT. For a given train number and date, it displays the journey with these elements:

- operational points
- speeds per train series and brake series
- slow zones, curves and level crossings
- radio channels
- the current position and punctuality
- the driving advice from TMS-VAD, which recommends speeds for the current operational situation

Beyond the UIC standard, the DAS-Client shows RU-specific notes, the driver's personal notes and brake sheet information. It uses the motion sensor and GPS to warn the driver ahead of a closed signal.

The DAS-Backend fetches segment profiles and train characteristics from TMS-VAD in advance. The DAS-Client stores them locally for offline use. The DAS-Backend also acts as a proxy for the brake sheet. It stores the driver's personal notes, and the DAS-Client uses it to create, read, update and delete them.

The DAS-Admin-Tool is a web application. Railway undertakings use it to manage RU-specific notes, links, features and bank holidays. It is also used to manage the supported app versions and the railway undertakings of each participating tenant.

More detailed requirements can be found in the [project's issues](https://github.com/SchweizerischeBundesbahnen/DAS/issues).

## Next

Dive right into the following section to get started:

{{< cards >}}
{{< card link="01_introduction" title="Context 1" icon="document-text" subtitle="Start with ..." >}}
{{< /cards >}}

{{< list-files dir="public/usecases" regexp=".pdf$" >}}
