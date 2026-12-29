# Console steps (us-east-1)

1. EC2 > Launch instance: `web-apache` and `web-nginx`, Amazon Linux 2023, no key pair.
2. Security group `web-sg`: HTTP (80) from anywhere, SSH (22) from the prefix list `com.amazonaws.us-east-1.ec2-instance-connect`.
3. Connect with EC2 Instance Connect and run `scripts/apache.sh` and `scripts/nginx.sh`.
4. Volumes > create a 1 GiB gp3 volume in the same Availability Zone as `web-apache`, attach it as `/dev/sdf`, run `scripts/ebs-setup.sh`.
5. Create a snapshot, create a volume from it in the zone of `web-nginx`, attach it, run `scripts/ebs-restore.sh`.
6. Create an S3 bucket and an EC2 role `ec2-s3-read` with `AmazonS3ReadOnlyAccess`, then attach the role to `web-apache`.
7. Practice tests: remove the HTTP rule (timeout), stop `httpd` (refused), remove the role (S3 fails).
8. Clean up: terminate instances, delete volumes, snapshot and bucket.
