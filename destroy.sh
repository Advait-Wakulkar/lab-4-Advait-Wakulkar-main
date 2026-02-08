#!/bin/bash

# Set the stack name
STACK_NAME="my-first-cloudformation-stack"  # Replace with your actual stack name

# Set the region
REGION="us-east-1"  # Replace with your desired AWS region

# Run the AWS CLI command to delete the stack
aws cloudformation delete-stack --stack-name "$STACK_NAME" --region "$REGION"

# Optionally, wait for the stack to be deleted
aws cloudformation wait stack-delete-complete --stack-name "$STACK_NAME"

# Output the result
echo "Stack $STACK_NAME has been deleted successfully."
