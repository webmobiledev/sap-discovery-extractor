# Service Binding

Create the service binding in ADT with these settings:

- Object type: `Service Binding`
- Name: `ZUI_S4A_DISCOVERY_O4`
- Service Definition: `ZUI_S4A_DISCOVERY`
- Binding Type: `OData V4 - UI`
- Publish after activation: `Yes`

Required runtime settings:

- Default page size: `100`
- Maximum page size: `100`

After activation:

1. Open the binding preview.
2. Use `Preview` to open the generated Fiori Elements UI.
3. Use the service URL from the binding to test:

```text
/sap/opu/odata4/.../CompanyCode?$filter=Country eq 'DE'&$select=CompanyCode,Country&$top=5
```

The page-size cap is configured in the service binding, not in the CDS source itself.

