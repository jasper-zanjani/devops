# Microsoft Entra

!!! info

    === "Features"

        -   [**Enterprise State Roaming**](https://learn.microsoft.com/en-us/entra/identity/devices/enterprise-state-roaming-enable) allows users to securely synchronize user settings and application settings to Azure.
        It is required for Entra users to be able to change their password on-prem or in the clooud.

        -   **Business-to-business (B2B)** collaboration allows you to invite **guest users** into your own ([What is guest user access in Microsoft Entra B2B?](https://docs.microsoft.com/en-us/azure/active-directory/external-identities/what-is-b2b))

    === "Licensing"

        - [Licenses](https://learn.microsoft.com/en-us/entra/fundamentals/whatis#what-are-the-microsoft-entra-id-licenses)
        - [Assign or remove licenses in the Azure Active Directory Portal](https://docs.microsoft.com/en-us/azure/active-directory/fundamentals/license-users-groups)
        - [Configure Microsoft 365 user account properties with PowerShell](https://docs.microsoft.com/en-us/microsoft-365/enterprise/configure-user-account-properties-with-microsoft-365-powershell?view=o365-worldwide)


--8<-- "includes/entra/info.md"

#### Enterprise applications

!!! tip

    ```sh title="az ad app"
    --8<-- "includes/cmd/az/ad-app.sh"
    ```

--8<-- "includes/entra/enterprise-applications.md"

#### Service principals

!!! tip

    ```sh title="az ad sp"
    --8<-- "includes/cmd/az/ad-sp.sh"
    ```

--8<-- "includes/entra/service-principals.md"
