#!/bin/bash

# Set the stack name
STACK_NAME="my-first-cloudformation-stack"

# Set the region
REGION="us-east-1"

# Specify the CloudFormation template file path
TEMPLATE_FILE="src/lab2Stack.yaml"

# Define parameters (customize these as needed)
KEY_PAIR_NAME="vockey" # This is the default in AWS academy

# Run the AWS CLI command to create the stack
#Option 1: No key pair is available, but the script runs on an EC2 instance with an assigned IAM role.
#Option 2: A key pair name is available (e.g., vockey, which is the default in AWS Academy).
if [ -z "$KEY_PAIR_NAME" ]; then
  aws cloudformation create-stack --stack-name "$STACK_NAME" \
    --template-body "file://$TEMPLATE_FILE" \
    --region "$REGION"
else
  aws cloudformation create-stack --stack-name "$STACK_NAME" \
    --template-body "file://$TEMPLATE_FILE" \
    --parameters ParameterKey=KeyPairName,ParameterValue="$KEY_PAIR_NAME" \
    --region "$REGION"
fi

# Optionally, wait for the stack to be created
aws cloudformation wait stack-create-complete --stack-name "$STACK_NAME"

# Output the result
echo "Stack $STACK_NAME has been created successfully."
