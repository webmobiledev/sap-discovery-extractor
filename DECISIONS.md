## 1. Why these released CDS sources?

I chose:

- `I_CompanyCode`
- `I_Plant`
- intended storage-location source via a released CDS view rather than direct table access

because they are the clean-core public abstraction for the business objects required by the task. They avoid direct reads on `T001`, `T001W`, and `T001L`, which the brief explicitly forbids.

What I checked conceptually for clean-core compliance:

- the source is a released SAP-provided CDS API, not a table
- it represents the same business object the extractor needs
- it is suitable for read-only consumption in ABAP Cloud

That satisfies the design goal of surviving customer upgrades better than direct DDIC-table access.

Practical blocker observed in the shared ABAP trial runtime:

- `I_CompanyCode` and `I_Plant` are available
- no released storage-location CDS source was discoverable in ADT search for:
  - `I_StorageLocation`
  - `I_StorageLocationStdVH`
  - broader `StorageLocation*` / `StorLoc*` searches

So the repository design stays clean-core, but activation of the `StorageLocation` entity is runtime-blocked in this specific trial landscape unless moved to another SAP system that exposes the needed released CDS source.

## 2. DCL behavior without S_TABU_DIS

The DCL is defined on CDS entities and restricts access by company code using an authorization aspect, not by direct table authorization.

Expected behavior for a user with no matching authorization values:

- HTTP `200`
- empty result set or partial result set, depending on what authorizations exist

In other words, the DCL filters rows rather than raising a table-authorization error from direct table access.

## 3. Bottleneck at 40,000 plants

The main bottleneck in the current design is not correctness, but service volume:

- large entity sets
- expensive expansions such as `CompanyCode -> Plant -> StorageLocation`
- payload size when consumers underuse `$select`

The most likely failure mode is response size and latency, especially if clients issue wide reads with `$expand`.

The current mitigation is server-side paging, capped at 100 in the binding. That prevents unbounded first-page payloads, but it does not remove the cost of expensive expansions or repeated round-trips.

## 4. What would change for S/4HANA on-premise?

Concrete differences:

1. Released-object policy may differ.
   On-premise systems may expose different released CDS views, or the customer may push for classic access patterns that are not acceptable in ABAP Cloud.

2. Authorization modeling may need adjustment.
   On-premise roles, authorization objects, and business-role setup are often customer-specific and less standardized than ABAP Cloud trial setups.

3. Service publishing and transport handling differ.
   On-premise landscapes usually require classic transport governance, Gateway/service activation conventions, and environment-specific deployment steps that differ from BTP ABAP Environment.
