# Cloud-Based Linux Server Deployment with GitHub Version Control and Automation

## Project Overview

This project demonstrates core DevOps fundamentals by deploying an internal project website for ABC Technologies on an AWS Ubuntu EC2 instance. It covers custom AWS networking, Linux server administration, Apache web hosting, Bash automation scripting, system log monitoring, and version control using Git and GitHub.

## AWS Architecture

The cloud infrastructure is built inside a custom AWS network:

- **VPC:** Custom VPC (`10.0.0.0/16`)
- **Subnet:** Public Subnet (`10.0.0.0/24`) with auto-assign public IPv4 enabled
- **Internet Gateway (IGW):** Attached to the VPC for internet access
- **Route Table:** Routes outbound traffic (`0.0.0.0/0`) to the Internet Gateway and is associated with the Public Subnet
- **Security Group:** Allows inbound **SSH (Port 22)** and **HTTP (Port 80)** traffic
- **EC2 Instance:** Ubuntu Server LTS running Apache Web Server

## Installation Steps

1. **AWS Setup:** Created the Custom VPC, Public Subnet, Internet Gateway, Route Table, Security Group, and launched an Ubuntu EC2 instance.
2. **Server Connection:** Connected to the EC2 instance via SSH using the `.pem` key pair.
3. **Package Installation:** Updated Ubuntu packages and installed `git`, `apache2`, `curl`, and `vim`.
4. **Website Deployment:** Created a custom `index.html` page and deployed it to `/var/www/html/index.html`.
5. **Automation & Logging:** Created Bash scripts for health checks, Apache monitoring, and backups, and generated a system log report (`log-report.txt`).
6. **Version Control:** Initialized Git, worked on a feature branch, merged into `main`, and pushed the project to GitHub.

## Commands Used

```bash
# Update system and install required packages
sudo apt update && sudo apt upgrade -y
sudo apt install git apache2 curl vim -y

# Enable and check Apache service
sudo systemctl enable --now apache2
sudo systemctl status apache2

# Make Bash scripts executable and run them
chmod +x health-check.sh apache-monitor.sh backup.sh
./health-check.sh
./apache-monitor.sh
./backup.sh

# Analyze system logs
sudo journalctl -t sshd-session --no-pager
sudo journalctl -p err -n 20 --no-pager

# Git workflow
git init
git checkout -b feature-automation
git add .
git commit -m "Add project files and scripts"
git checkout main
git merge feature-automation
git push -u origin main
```

## Folder Structure

```text
DevOps-Fundamentals-Project/
├── README.md
├── index.html
├── health-check.sh
├── apache-monitor.sh
├── backup.sh
├── log-report.txt
├── screenshots/
│   ├── aws-setup-ec2.png
│   ├── aws-setup-sg.png
│   ├── aws-setup-vpc.png
│   └── github.png
│   ├── website.png
└── documentation/
    └── Project_Report.pdf
```

## Challenges Faced

- **Unable to Connect via EC2 Web Interface (EC2 Instance Connect):** After launching the EC2 instance inside a custom VPC, the browser-based SSH connection (EC2 Instance Connect) failed to establish. Resolved this by verifying the public IP assignment, confirming the Route Table pointed `0.0.0.0/0` to the Internet Gateway, ensuring inbound Port 22 was open in the Security Group, and connecting directly via local terminal SSH using the `.pem` key pair.
- **Service Restart Permissions in Bash:** The `apache-monitor.sh` script initially failed to restart Apache when run as a non-root user. Adding `sudo` to the `systemctl start` command and testing by manually stopping `apache2` ensured the auto-recovery logic worked reliably.

## Learning Outcomes

- Provisioned and configured custom AWS networking (VPC, Subnets, IGW, Route Tables, and Security Groups).
- Administered an Ubuntu Linux server and deployed a live webpage using Apache.
- Automated routine server health checks, service restarts, and timestamped backups with Bash.
- Analyzed Linux system and SSH logs for troubleshooting.
- Managed code and documentation cleanly using Git branching, merging, and GitHub.
