#!/bin/bash

# Create the keys directory if it doesn't exist
mkdir -p keys

# Generate SSH key pair
ssh-keygen -t rsa -b 4096 -f keys/terraform_key -N ""

# Convert the public key to the format AWS expects
cat keys/terraform_key.pub > keys/terraform_key_aws.pub

echo "SSH key pair has been generated:"
echo "Private key: keys/terraform_key"
echo "Public key: keys/terraform_key_aws.pub"