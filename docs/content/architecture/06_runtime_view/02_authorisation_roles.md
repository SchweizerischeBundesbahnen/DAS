---
title: 6.2 Authorisation and Roles
draft: true
cascade:
  type: docs
---

Remarks:
* Every RU has its own Authentication (IAM) system and is therefore not controlled by one specific RU (like SBB) or the DAS devOps Team.
* The RU Device-Management system (MDM) may depend on IAM rights/roles (for e.g. Mobile-App distribution per trusted user).

## Roles for DAS-Client App users

### Driver
`driver`
de: Lokpersonal

Train/engine driver with permission to perform a vehicle-journey, including staff in education.

### Observer
`observer`
de: Beobachter

Any App user without permission to perform a vehicle-journey (for e.g. de:Fahrdienstleiter (FDL)).

### SBB Cargo
`sbb_cargo`
de: SBB Cargo Lokpersonal

An SBB App user with permission to fetch transport papers.

## Roles for DAS-Admin-Tool users
App roles apply per tenant, not per RU. A role assigned in a tenant applies to all RUs of that tenant.

### RU Admin
de: EVU Admin

An RU administrator maintains the RU areas of the `DAS-Admin-Tool`: Hinweise, Titel und Texte, Spezielle
Feiertage, Externe Absprünge and DAS Mobile Features. The role is split into one reader role and one
writer role per area, described in the next two sections.

`ru_admin` is the deprecated predecessor. It reads and writes all RU areas. DAS keeps it for backward
compatibility until all organisations assign `ru_reader` and the writer roles. It will then be removed.

#### RU Reader
`ru_reader`
de: EVU Leser

Reads all RU areas of the `DAS-Admin-Tool`. Every RU writer role requires `ru_reader` in addition.
Without it, a writer role grants no access.

#### RU Writers
A writer role adds write and delete access to one RU area:

| Role                        | Area (de)                 |
|-----------------------------|---------------------------|
| `ru_indication_writer`      | Hinweise, Titel und Texte |
| `ru_special_holiday_writer` | Spezielle Feiertage       |
| `ru_external_link_writer`   | Externe Absprünge         |
| `ru_feature_toggle_writer`  | DAS Mobile Features       |

### Admin
`admin`
de: Admin

DAS Administrator with global rights for `DAS-Admin-Tool` settings.

## DAS Role comparison to TMS-VAD Roles
Roles within DAS remain consistent over all vehicle-journeys. However, per train instance the currently active driver is needed additionally:

| Role DAS                                       | Role assigned to TMS-VAD          |
|------------------------------------------------|-----------------------------------|
| `Driver` - active person on train nr: 1234     | active `Driver` on train nr: 1234 |  
| `Driver` - NOT active person on train nr: 1234 | `Observer` on train nr: 1234      |  
| `Observer`                                     | `Observer` on train nr: 1234      |  

A `Driver` is also an `Observer`, therefore an explicite distinction for non-active `Driver` is not necessary.
