The container apps [**environment**](https://learn.microsoft.com/en-us/azure/container-apps/environment) is a secure boundary around one or more container apps and jobs.

The environment type determines compute resources and billing method.

- The [**workload profiles**](https://learn.microsoft.com/en-us/azure/container-apps/structure) type allows different consumption profiles to be used which feature different amounts of compute resources (4 vCPUs with 8 GB of memory) unless a dedicated workload profile is used.
  This type supports both the Consumption and Dedicated [plans](https://learn.microsoft.com/en-us/azure/container-apps/plans).

- The **consumption-only** environment type is legacy and non-default, and usable only with the Consumption plan.

Workload profiles types support user-defined routes (UDRs), egress through Azure NAT Gateway, and creating private endpoints in the container app environment.

