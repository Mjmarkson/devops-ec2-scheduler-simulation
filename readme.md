# EC2 Auto Start/Stop Simulation using Docker + Bash + Cron

## Overview

This project simulates AWS EC2 lifecycle automation locally using Docker containers, Bash scripting, and Cron jobs.

Instead of provisioning real EC2 instances in AWS, Docker containers were used to represent compute resources. A scheduler script automatically starts and stops containers at specific times.

The purpose of this lab was to understand how cloud resource scheduling works and simulate an AWS workflow locally.

---

## Architecture

```text
Cron Scheduler
      ↓
Bash Script
      ↓
Docker Container (EC2 Simulation)
      ↓
Nginx Web Server
```

---

## Tools Used

- Docker
- Bash
- Cron
- LocalStack
- VS Code
- Linux commands

---

## Project Structure

```text
level1-ec2-nginx/
│
├── script/
│   ├── nginx.sh
│   └── scheduler.sh
│
└── README.md
```

---

## Step 1: Create Nginx Container

Run:

```bash
docker run -d --name dev-nginx nginx
```

Verify:

```bash
docker ps
```

---

## Step 2: Scheduler Script

Created:

```bash
scheduler.sh
```

Purpose:

- Check current time
- Compare against configured schedule
- Start container automatically
- Stop container automatically

Example:

```bash
#!/bin/bash

PATH=/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin

DOCKER=/usr/local/bin/docker

CURRENT_TIME=$(date +%H:%M)

START_TIME="00:29"
STOP_TIME="20:00"

CONTAINER_ID=$($DOCKER ps -aq --filter name=dev-nginx)

echo "Current time: $CURRENT_TIME"

if [ "$CURRENT_TIME" = "$START_TIME" ]; then

    echo "START"

    $DOCKER start $CONTAINER_ID

elif [ "$CURRENT_TIME" = "$STOP_TIME" ]; then

    echo "STOP"

    $DOCKER stop $CONTAINER_ID

else

    echo "No action needed"

fi
```

---

## Step 3: Cron Configuration

Configured cron:

```bash
* * * * * /bin/bash /Users/mac/DevOpsLabs/Devops-localstack-labs/level1-ec2-nginx/script/scheduler.sh >> /tmp/scheduler.log 2>&1
```

Verify cron:

```bash
crontab -l
```

---

## Challenges Faced

### Docker not found inside cron

Error:

```text
docker: command not found
```

Cause:

Cron runs with a limited environment and PATH variables.

Fix:

```bash
PATH=/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
```

Verification:

```bash
which docker
```

Output:

```bash
/usr/local/bin/docker
```

---

## Skills Practiced

- Docker container management
- Bash scripting
- Cron scheduling
- Automation troubleshooting
- Environment debugging
- Infrastructure lifecycle simulation

---

## Future Improvements

- Multi-instance scheduling
- Tag-based EC2 simulation
- Terraform integration
- EventBridge/Lambda simulation
