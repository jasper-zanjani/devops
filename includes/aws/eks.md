**Elastic Kubernetes Service** 

### Tasks

<div class="grid cards" markdown>

-   #### Clusters

    ---

    ```sh
    aws eks list-clusters

    # Add new context to .kube/config
    aws eks --region $(terraform output -raw region) update-kubeconfig --name $(terraform output -raw cluster_name)
    ```


</div>

### Other services

<div class="grid cards" markdown>


-   #### Shared storage

    ---

    - **EFS** (Elastic File Store) is a managed NFS service that can be shared among thousands of EC2 instances for Linux
    - **FSx** is a managed SMB file service for Windows
    - **FSx for Lustre** 

-   #### Systems Manager

    Most **Amazon Machine Images (AMI)** come with the Systems Manager agent preinstalled.
    The IAM policy **AmazonSSMManagedInstanceCore** needs to be attached at a minimum.

-   - **Backup**

    


</div>
