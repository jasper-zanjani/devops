#### Login

AWS CLI options, including login credentials, are managed with the [**configure**](https://docs.aws.amazon.com/cli/latest/reference/configure/) command.

```sh
# Interactively provide Access and Secure Keys
aws configure
```

The keys are stored in a cleartext INI config at **$HOME/.aws/credentials**; AWS CLI settings are stored in another INI config at **$HOME/.aws./config**.

Configuration values, including the secret key, can be displayed using [**get**](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/configure/get.html)

```sh
aws configure get aws_secret_access_key
```

Credentials can also be displayed or exported using [**export-credentials**](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/configure/export-credentials.html)

```sh
aws configure export-credentials
```

#### Profiles

Without specifying one, a profile named "default" is created on first providing access credentials.

Additional profiles can be created to manage multiple accounts.

```sh title="Profiles"
# Start a new profile named corp for corporate access
aws configure --profile corp

# Confirm
aws configure list-profiles
```
