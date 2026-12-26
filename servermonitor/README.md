# Linux Server Monitoring Script

## Project Overview

A Bash automation project that collects basic Linux server information and monitors system resources.

**Features**

1. Displays current user, hostname, and date.
2. Monitors disk usage.
3. Warns when disk usage reaches 80%.
4. Monitors RAM usage.
5. Warns when memory usage reaches 80%.
6. Checks availability of Git, Docker, Curl, and Python3.
7. Records monitoring timestamps and warnings in a log file.

## Requirements

1. Linux environment
2. Bash
3. Standard Linux utilities: `df`, `free`, `awk`, and `date`

## How to Run
```bash
chmod +x monitor.sh
./monitor.sh
```

## Log Location

The script writes its log to:

`$HOME/server-monitor.log`

## Learning Objectives

This project demonstrates practical Bash scripting, Linux resource monitoring, conditional statements, loops, functions, command availability checks, and basic logging.

## Project Status

Educational project under active development


## Author : Shogun
Beginner DevOps Learning Project
