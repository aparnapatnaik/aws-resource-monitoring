#!/bin/bash

###########################
# Author: Aparna
# Date: 15-02-2026
# Version: v1 (Draft)
# This script reports resource usage at scheduled time
###########################

REPORT_FILE="/home/ubuntu/aws_resource_report.log"

set -x

echo "=======================================" >> "$REPORT_FILE"
echo "AWS Resource Report - $(date)" >> "$REPORT_FILE"
echo "=======================================" >> "$REPORT_FILE"

# list s3 buckets
echo "print list of s3 buckets" >> "$REPORT_FILE"
aws s3 ls >> "$REPORT_FILE"

# list EC2 Instances
echo "print ec2 instances" >> "$REPORT_FILE"
aws ec2 describe-instances >> "$REPORT_FILE"
aws ec2 describe-instances \
| jq -r '.Reservations[].Instances[] | select(.State.Name=="running") | .InstanceId' \
>> "$REPORT_FILE"

# list lambda functions
echo "print list of lambda function" >> "$REPORT_FILE"
aws lambda list-functions >> "$REPORT_FILE"

# list IAM users
echo "print list of iam users" >> "$REPORT_FILE"
aws iam list-users >> "$REPORT_FILE"

echo "Report completed at $(date)" >> "$REPORT_FILE"
echo "---------------------------------------" >> "$REPORT_FILE"

