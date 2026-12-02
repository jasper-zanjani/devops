In order to delegate IAM functions to Microsoft Entra, an application must be registered.
[App registration](https://learn.microsoft.com/en-us/entra/identity-platform/app-objects-and-service-principals) creates an identity configuration that allows it to integrate with Microsoft Entra and communicate with a tenant.
This configuration includes:

- Global **application (client) ID**: globally unique ID for the app, used by other services.
- Internal **object ID**: directory-specific object that is unique **within the tenant**, used when querying the object through Microsoft Graph.

[**Provisioning**](https://kubotana.logicmonitor.com/santaba/uiv4/alert#detail~id=LME10863281&type=eventAlert) is the process by which Entra automatically manages identities and roles in cloud applications.
It is distinct from authentication, such as by single sign-on (SSO), which refers to the process of users signing in.

Key to the Microsoft Entra provisioning service is the **System for Cross-Domain Identity Management** (SCIM), a user management protocol and API endpoint provided by the application vendor or provisioning agent.
The SCIM endpoint allows Entra to manage users programmatically.

Applications in the Microsoft Entra gallery support one of two provisioning modes:

- Manual, where there is no automatic Entra provisioning connector
- Automatic, where an Entra provisioning connector allows automatic management of user identities

!!! tip

    When creating a trust relationship between an application and an external identity provider, several pieces of information are needed, the most import of which are:

    - **issuer** is the URL of the IdP and must match the `issuer` claim of the external token being exchanged
    - **subject** identifies the external software workload and must match the `sub` claim of the external token being exchanged

    <div class="grid cards" markdown>

    ```sh
    --8<-- "includes/cmd/az/ad-app-federated-credential.sh"
    ```

    ```json title="Github Actions workflow environment"
    {
      "name": "░▓▓░▒░▒▓░▒▒░░░░",
      "issuer": "https://token.actions.githubusercontent.com/",
      "subject": "repo:▒░▓▓▒░░▓/marketing-disclaimer:environment:development",
      "audiences": ["api://Azure-ADTokenExchange"]
    }
    ```

    </div>

    Creating a federated identity credential in the portal demands the organization and repository IDs, ostensibly to future-proof the trust relationship against future name changes.
    
[**Federated identity credentials**](https://learn.microsoft.com/en-us/entra/workload-id/workload-identity-federation-create-trust) are a new type of credential that enables workload identity federation for software workloads.
This allows a workload or external identity provider to access Microsoft Entra-protected resources without the need to manage secrets.
This represents a pattern where user authentication is delegated to an external identity provider (IdP).

