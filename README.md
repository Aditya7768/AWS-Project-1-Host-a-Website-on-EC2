# AWS Project 1: Host a Website on EC2

A hands-on revision of EC2, Apache, Nginx, EBS, IAM and S3, done in the AWS Console (us-east-1).

## What I did

- Launched two Amazon Linux 2023 servers: `web-apache` and `web-nginx`
- Hosted a simple web page with Apache and Nginx
- Created and attached a 1 GiB EBS volume, then formatted and mounted it
- Took a snapshot and restored it on the second server
- Gave EC2 read-only access to S3 using an IAM role, with no access keys on the server

## Commands

### Apache
```bash
sudo dnf update -y
sudo dnf install -y httpd
sudo systemctl enable --now httpd
echo "<h1>Hello from Apache</h1>" | sudo tee /var/www/html/index.html
```

### Nginx
```bash
sudo dnf update -y
sudo dnf install -y nginx
sudo systemctl enable --now nginx
echo "<h1>Hello from Nginx</h1>" | sudo tee /usr/share/nginx/html/index.html
```

### EBS volume (on web-apache)
```bash
lsblk                                  # find the new disk
sudo mkfs -t xfs /dev/nvme1n1          # new empty volumes only
sudo mkdir /data
sudo mount /dev/nvme1n1 /data
echo "my important file" | sudo tee /data/test.txt
```

### Restored volume (on web-nginx)
```bash
lsblk
sudo mkdir /restore
sudo mount /dev/nvme1n1 /restore       # do not format
cat /restore/test.txt
```

### IAM role test
```bash
aws s3 ls
aws s3 ls s3://<BUCKET_NAME>
aws s3 cp up.txt s3://<BUCKET_NAME>/   # AccessDenied with read-only access
```

## Problems and fixes

| Problem | Fix |
|---|---|
| Web page not opening | Use `http://`, allow port 80, check the web server is running |
| `httpd.service could not be found` | The Apache check was run on the Nginx server |
| Could not change a prefix list rule to `0.0.0.0/0` | Delete the rule and add a new one |
| Volume and instance in different zones | Create the volume in the instance's Availability Zone |
| Attached as `/dev/sdf` but not visible by that name | Run `lsblk`; it appeared as `nvme1n1` |
| S3 listing gave AccessDenied | Attach `AmazonS3ReadOnlyAccess` to the role |

## Folder contents

- [STEPS.md](STEPS.md): console steps
- `scripts/`: shell scripts

## Screenshots

### apache-install

![apache-install](screenshots/01-apache-install.png)

### nginx-install

![nginx-install](screenshots/02-nginx-install.png)

### nginx-running

![nginx-running](screenshots/03-nginx-running.png)

### security-group-error

![security-group-error](screenshots/04-security-group-error.png)

### restore-from-snapshot

![restore-from-snapshot](screenshots/05-restore-from-snapshot.png)

### iam-role-s3-test

![iam-role-s3-test](screenshots/06-iam-role-s3-test.png)
