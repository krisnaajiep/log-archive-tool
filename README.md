# Log Archive Tool

> A tool to archive logs from the CLI with the date and time.

## Table of Contents

## General Information

This is a CLI tool written in Bash to archive logs from `/var/log` by compressing them into a `tar.gz` file and storing them in the `Archives` directory inside the user's home directory. The tool records the date and time of archiving to a file.

## Setup

To run this script, you’ll need the following pre-installed commands:

* tar

How to run:

1. Clone the repository

   ```bash
   git clone https://github.com/krisnaajiep/log-archive-tool.git
   ```

2. Change the current working directory

   ```bash
   cd log-archive-tool
   ```

3. Add the execute permission to the script

   ```bash
   chmod +x log-archive.sh
   ```

4. Execute the script

   ```bash
   ./log-archive.sh
   ```

## Usage

```bash
Usage: ./log-archive.sh DIRECTORY...

Log archive tool for log directories in '/var/log'

Options:
  -h, --help     Show this help message and exit
```

Example archive file:

```bash
$ ls $HOME/Archives
log_archive_20260223_132108.tar.gz
```

Note: if you need root permission to read `/var/log`, run the script as root.

```bash
sudo ./log-archive.sh
```

## Project Status

Project is: _complete_.

## Acknowledgements

This project was inspired by [roadmap.sh](https://roadmap.sh/projects/log-archive-tool).
