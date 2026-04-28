# Task 1 - Discovery Extractor CDS Service

This repository contains a read-only OData V4 extractor service for:

- `CompanyCode`
- `Plant`
- `StorageLocation`

The design follows the Task 1 constraints:

- no custom tables
- released SAP sources only
- clean-core CDS access
- DCL with `#CHECK`
- interface/root CDS layer plus projection CDS layer
- OData V4 service definition with service-binding instructions

## Source objects

### Interface / business CDS layer

- `ZI_S4A_COMPANYCODE`
- `ZI_S4A_PLANT`
- `ZI_S4A_STORAGELOCATION`

### OData-facing projection layer

- `ZC_S4A_COMPANYCODE`
- `ZC_S4A_PLANT`
- `ZC_S4A_STORAGELOCATION`

### Authorization

- `ZR_S4A_DISCOVERY`

### Service

- Service definition: `ZUI_S4A_DISCOVERY`
- Service binding name to create in ADT: `ZUI_S4A_DISCOVERY_O4`

## Activation steps in ABAP Cloud Trial

1. Create an ABAP package, for example `ZFITGAP` or another writable `Z*` package.
2. Create the DDLS objects from the files in `src/`.
3. Activate the CDS interface views:
   - `ZI_S4A_COMPANYCODE`
   - `ZI_S4A_PLANT`
   - `ZI_S4A_STORAGELOCATION`
4. Activate the projection views:
   - `ZC_S4A_COMPANYCODE`
   - `ZC_S4A_PLANT`
   - `ZC_S4A_STORAGELOCATION`
5. Activate the DCL:
   - `ZR_S4A_DISCOVERY`
6. Create and activate the service definition:
   - `ZUI_S4A_DISCOVERY`
7. Create the service binding described in [SERVICE_BINDING.md](/Users/dragon/tasks/Task1/SERVICE_BINDING.md:1)
8. Publish the service binding.

## Shared trial runtime limitation

In the shared ABAP trial runtime used for this task run, `CompanyCode` and `Plant` sources can be modeled against released CDS views, but the expected released storage-location CDS source is not present in the runtime catalog.

What was checked in ADT:

- search for `I_StorageLocation`
- search for `I_StorageLocationStdVH`
- broader searches for `StorageLocation*` and `StorLoc*`

Result:

- no released storage-location CDS source was available in this trial system

What that means:

- the Task 1 design remains clean-core and source-correct at repository level
- the `StorageLocation` entity cannot be activated honestly in this specific shared trial runtime without violating the brief's rule against direct table access or invented custom tables
- a different SAP system or ABAP runtime variant may expose the required released storage-location source

## Validation checklist

### Fiori Elements preview

Open the service binding preview and confirm that list pages show data for:

- CompanyCode
- Plant
- StorageLocation

### Browser test

Run a request similar to:

```text
/sap/opu/odata4/.../CompanyCode?$filter=Country eq 'DE'&$select=CompanyCode,Country&$top=5
```

Expected:

- JSON response
- only selected fields returned
- server-side paging active

### DCL test

1. Log in with a second user whose company-code authorization is restricted.
2. Call the same service again.
3. Confirm fewer rows are returned.

## Notes

- This implementation relies on released SAP CDS sources such as `I_CompanyCode` and `I_Plant`.
- The storage-location source is runtime-dependent. In this shared trial run, no released storage-location CDS source was discoverable in ADT.
- Default page size is configured in the service binding.
- `$expand` support is provided through the exposed CDS associations between company code, plant, and storage location.
