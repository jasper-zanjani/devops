# Interactively provide Access and Secure Keys
aws configure

# Display secret key
aws configure get aws_secret_access_key

# Display or export credentials
aws configure export-credentials

# Display profiles
aws configure list-profiles

# Start a new profile
aws configure --profile $NAME

