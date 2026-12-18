---
title: 8.2 Authentication and Authorization
draft: true
cascade:
  type: docs
---

DAS uses a multi-tenant Microsoft Entra ID with OpenID Connect and OAuth 2.0 ([Authentication ADR](../../09_design_decisions/authentication_adr/)).
Users sign in with the account of their own organisation.
`DAS-Client` and `DAS-Admin-Tool` send the access token with every request to `DAS-Backend`.
`DAS-Backend` validates the token and grants access by the tenant and the roles in it.

The roles are described in [6.2 Authorisation and Roles](../../06_runtime_view/02_authorisation_roles/).

## Sign-in at a glance

```mermaid
sequenceDiagram
    actor U as User
    participant C as DAS-Client or DAS-Admin-Tool
    participant E as Entra ID, tenant of the user
    participant B as DAS-Backend
    U->>C: open the app
    C->>E: authorization code flow with PKCE
    E-->>C: ID token and access token
    C->>B: request with the access token
    B->>E: load the signing keys of the tenant, cached
    B-->>C: data of the tenant's RUs, limited by the roles
```

## Tenants

A tenant is the Entra ID directory of one organisation. The DAS applications are registered as multi-tenant
applications, so a user of any participating organisation signs in at the shared endpoint
`https://login.microsoftonline.com/common` and Entra ID routes the user to the home tenant.

`DAS-Backend` keeps the participating tenants in the table `tenant`. A tenant has a name, the Entra ID tenant ID,
the railway undertakings (RUs) that belong to it, and a flag that allows the role `admin`.

## Applications and flows

| Application               | Flow                                        | Library                                                                           |
|---------------------------|---------------------------------------------|-----------------------------------------------------------------------------------|
| `DAS-Client`              | Authorization code with PKCE                | [sbb_oidc](https://pub.dev/packages/sbb_oidc), which wraps MSAL                   |
| `DAS-Admin-Tool`          | Authorization code with PKCE, refresh token | [angular-auth-oidc-client](https://github.com/damienbod/angular-auth-oidc-client) |
| `DAS-Backend`             | Resource server, validates access tokens    | Spring Security                                                                   |
| `DAS-Backend` as a caller | Client credentials                          | Spring Security OAuth2 client                                                     |
| Swagger UI of the backend | Authorization code with PKCE                | springdoc                                                                         |
| End-to-end tests in CI    | Client credentials                          |                                                                                   |

All user-facing applications request one scope, `api://<DAS API application ID>/.default`.

## Tokens

Two tokens matter for DAS:

* The **access token** is issued for the DAS API. `DAS-Backend` reads the roles from its claim `roles`.
* The **ID token** is issued for the client application. `DAS-Client` and `DAS-Admin-Tool` read the tenant ID
  (`tid`) and the roles from it to decide what to show.

Each token carries the roles of its own application. An organisation therefore assigns a role twice: on the DAS
API application and on the client application that the user works with. A role that is assigned on one of them
only leads to a user interface that does not match what the backend allows.

### What DAS-Backend checks

1. The issuer (`iss`) is an Entra ID v2.0 issuer, and its tenant ID is a tenant known to DAS.
2. The signature matches the signing keys of that tenant. The backend loads the keys from the tenant's key
   endpoint and caches them per tenant.
3. The audience (`aud`) contains the DAS API application ID.
4. The token is not expired.

A request without a valid token gets `401 Unauthorized`. A valid token without the required role or tenant gets
`403 Forbidden`. Both answers are [Problem Details](https://www.rfc-editor.org/rfc/rfc9457) documents.

### What the clients check

* `DAS-Client` accepts a login only if the tenant of the user is one of the trusted tenants and the user holds
  the role `driver` or `observer`.
* `DAS-Admin-Tool` accepts a login only if the tenant is in its list of allowed tenants and the user holds
  `ru_reader` or `admin`.

The roles are listed in [6.2 Authorisation and Roles](../../06_runtime_view/02_authorisation_roles/).

These checks improve the user experience. They are not the security boundary. `DAS-Backend` checks every
request again, and every other system that receives a token, such as the SFERA broker, runs its own checks.

## Authorization

### Roles per endpoint group

| Endpoints                                            | Required roles                                                                   |
|------------------------------------------------------|----------------------------------------------------------------------------------|
| Driver API (`/driver/v1/**`)                         | `driver` or `observer`                                                           |
| Transport papers (`/driver/v1/transport-papers/**`)  | `sbb_cargo`, and the user belongs to the SBB tenant                              |
| Read an RU area in the admin API                     | `ru_reader` or `admin`                                                           |
| Write an RU area in the admin API                    | `ru_reader` together with the writer role of the area, or `admin`                |
| App versions, companies and tenants in the admin API | `admin`                                                                          |
| Health endpoint and OpenAPI document                 | No token                                                                         |

The role `admin` is meant for the organisation that operates DAS. `DAS-Admin-Tool` shows the admin area only to
users of that organisation's tenant.

### Tenant and railway undertaking

Roles say what a user may do (functional authorization). The tenant says on which data (data authorization).

`DAS-Backend` takes the tenant from the issuer of the token and looks up the RUs of that tenant. RU
indications, special holidays, external links and RU features belong to an RU, and a user reads and writes them
for the RUs of the own tenant only. Templates for RU indications belong to a tenant.

A request for an entity of another tenant is answered with `404 Not Found`, as if the entity did not exist.
IDs of other tenants cannot be probed this way.

## Calls to other systems

`DAS-Backend` calls its downstream systems with its own identity. It requests a token with the client
credentials flow and one scope per downstream system. It does not forward the token of the user.

For a transport paper, `DAS-Backend` first checks the role and the tenant of the user, then fetches a
short-lived download link from the downstream system and redirects `DAS-Client` to it.

## SFERA broker

`DAS-Client` connects to the SFERA broker of the infrastructure manager over MQTT and passes the access token
of the user in the MQTT password, together with an OpenID profile name that the broker operator assigns to
each tenant. The broker validates the token by itself. `DAS-Backend` is not involved in this connection.

`DAS-Backend` connects to the same broker for the train journey preload with a client credentials token.

## Tokens on the tablet

`DAS-Client` stores the tokens in the secure storage of the operating system, which is the Keychain on iOS and
the Keystore on Android. MSAL renews the access token silently. Without a network connection, `DAS-Client`
keeps working with the last token for up to one day after its expiry, so that a driver is not locked out in a
tunnel or a dead spot. After that the user signs in again.

## Limitations

* **No distinction between RUs of one tenant.** The token carries the tenant, not the RU. The only exception is
  the role `sbb_cargo`, which separates SBB Cargo from the other RUs in the SBB tenant for transport papers.
* **No central user management.** Each organisation manages logins and role assignments in its own tenant (identity federation).
* **Drivers who work for several organisations** sign in with the account of the organisation they drive for
  and get the roles and RUs of that tenant.
* **RUs without their own tenant** use accounts in the tenant of another organisation, which then assigns the
  roles. They share the first limitation.

## Onboarding an organisation

The steps for an organisation with its own Entra ID tenant:

1. The organisation and the operator of DAS agree on the participation and exchange the tenant ID and the list
   of RUs.
2. An administrator of the organisation grants consent to the DAS applications. Entra ID then creates them as
   enterprise applications in the tenant of the organisation.
3. The organisation assigns its users or groups to the DAS roles on both applications, see [Tokens](#tokens).
4. The operator adds the tenant and its RUs to DAS, adds the tenant to the allowed tenants of `DAS-Client` and
   `DAS-Admin-Tool`, and asks the operator of the SFERA broker for an OpenID profile.

## Configuration

The settings below connect a deployment to its Entra ID applications.

| Component        | Setting                                                      | Purpose                                                      |
|------------------|--------------------------------------------------------------|--------------------------------------------------------------|
| `DAS-Backend`    | `AUTH_SERVICE_NAME`                                          | Application ID of the DAS API, expected as audience          |
| `DAS-Backend`    | `AUTH_SWAGGER_CLIENT_ID`                                     | Client of the Swagger UI                                     |
| `DAS-Backend`    | `SFERA_OAUTH_CLIENTID`, `SFERA_OAUTH_SECRET`                 | Client that the backend uses for all outgoing calls          |
| `DAS-Backend`    | `SFERA_OAUTH_SCOPE`, `ATLAS_OAUTH_SCOPE`, `ORCA_OAUTH_SCOPE` | Scope per downstream system                                  |
| `DAS-Backend`    | `ALLOWED_ORIGINS`                                            | Origins that may call the API from a browser                 |
| `DAS-Admin-Tool` | `AUTH_CLIENT_ID`, `AUTH_SCOPE`                               | Client of the admin tool and scope of the DAS API            |
| `DAS-Admin-Tool` | `ALLOWED_TENANT_IDS`, `ADMIN_TENANT_ID`                      | Tenants that may sign in, and the tenant of the operator     |
| `DAS-Client`     | `flavor.dart`                                                | Client, scope, trusted tenants and OpenID profile per flavor |

The operational setup of an installation, such as app registrations, group assignments and secrets, is
documented by its operator and is not part of the public documentation.

## Microsoft Entra ID references

* [Single and multitenant apps](https://learn.microsoft.com/entra/identity-platform/single-and-multi-tenant-apps):
  what a tenant is and who can sign in to a multi-tenant application.
* [Convert an app to multitenant](https://learn.microsoft.com/entra/identity-platform/howto-convert-app-to-be-multi-tenant):
  the shared endpoint `common` and why a multi-tenant application sees one issuer per tenant.
* [Application and service principal objects](https://learn.microsoft.com/entra/identity-platform/app-objects-and-service-principals):
  how consent creates an enterprise application in the tenant of each organisation.
* [App roles](https://learn.microsoft.com/entra/identity-platform/howto-add-app-roles-in-apps):
  the claim `roles`, and which application's roles end up in the ID token and in the access token.
* [The `.default` scope](https://learn.microsoft.com/entra/identity-platform/scopes-oidc#the-default-scope)
* [Validate access tokens](https://learn.microsoft.com/entra/identity-platform/access-tokens#validate-tokens):
  issuer, signature and signing keys for multi-tenant APIs.
