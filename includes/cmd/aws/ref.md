=== "c"

    ```sh
    --8<-- "includes/cmd/aws/aws-configure.sh"
    ```

=== "e"

    ```sh title="eks"
    --8<-- "includes/cmd/aws/aws-eks.sh"
    ```

=== "i"

    ```sh title="iam"
    --8<-- "includes/cmd/aws/aws-iam.sh"
    ```

=== "s"

    ```sh title="s3"
    --8<-- "includes/cmd/aws/aws-s3.sh"
    ```

    The [**s3api**](https://docs.aws.amazon.com/cli/latest/reference/s3api/index.html) subcommand is lower-level than **s3**
    
    ```sh title="s3api"
    --8<-- "includes/cmd/aws/aws-s3api.sh"
    ```

    1. 
    ```json title="policy.json"
    --8<-- "includes/configs/policy/aws-s3-public-bucket.json"
    ```


    ACLs are deprecated and no longer enabled by default: bucket policies are preferred.
    Enabling them requires changing the bucket ownership rule.

    ```sh title="Enable ACL"
    --8<-- "includes/cmd/aws/aws-s3api-acl.sh"
    ```

