Phase 1: Linux & Shell Scripting Mastery – Comprehensive Documentation & Portfolio Notes

Day 1–3: Linux OS Basics & Navigation
Core Concepts & Commands
pwd (Print Working Directory): Outputs the absolute path of the current directory you are operating in.

cd (Change Directory): Navigates through the Linux directory tree (e.g., cd / for root, cd ~ for home, cd .. to go back one level).

ls (List): Lists directory contents with advanced formatting flags like -l (long listing format), -a (hidden files), and -h (human-readable file sizes).

File & Directory Operations:

mkdir: Creates new directories (use -p for nested parent structures).

touch: Creates empty files or updates existing file timestamps.

cp: Copies files and directories (use -r for recursive directory copying).

mv: Moves or renames files and directories.

rm: Removes files and directories (use -rf with extreme caution to force-delete directories recursively).


Day 4–6: Permissions, Security, and User Management
Core Concepts & Commands
chmod (Change Mode): Modifies file/directory access permissions using numeric octal values (e.g., 755, 644) or symbolic notation (u+rwx, g+rx, o-r).

Deep Dive into File Permissions (chmod):

Every file and directory in Linux has three core permission types:

Read (r, value = 4): Allows viewing the contents of a file or listing the contents of a directory.

Write (w, value = 2): Allows modifying, appending, or deleting a file, or creating/deleting files inside a directory.

Execute (x, value = 1): Allows running a file as a script/program or entering/traversing through a directory.

Permissions are enforced across three distinct scopes:

User/Owner (u): The specific user who owns the file.

Group (g): A collection of users who share access rights to the file.

Others (o): Every other system user on the host.

Octal Calculation Example: Combining permissions calculates the numeric code (e.g., Read 4 + Write 2 + Execute 1 = 7). A standard secure script permission like 755 grants the Owner full access (7), while the Group and Others receive read and execute access (5).

chown (Change Owner): Transfers ownership of files and directories to specific users and groups (chown user:group filename).

umask: Defines the default permission mask applied to newly created files and directories by subtracting from baseline permissions.

User & Group Management:

useradd / usermod / userdel: Lifecycle management of system users.

/etc/passwd: The core configuration file containing user account details, UIDs, and default shells.

sudo: Grants authorized users administrative root privileges securely without logging in directly as the root user.



Day 7–9: Text Processing, Editors, Pipes, and Redirection
Core Concepts & Commands
I/O Redirection & Pipes:

>: Overwrites standard output to a file.

>>: Appends standard output to a file.

| (Pipe): Passes the output of one command as the input to another command.

Text Manipulation & Searching:

cat: Concatenates and displays file contents.

grep: Filters and searches text patterns using regular expressions.

sed & awk: Advanced stream editing and pattern scanning tools for log parsing and text transformation.

find: Locates files and directories based on name, size, modification date, or permissions.

Editors: nano (beginner-friendly terminal editor) and vim (advanced modal text editor for configuration file updates).


Day 10–12: Shell Scripting (Bash) & Automation
Core Concepts & Commands
Bash Scripting Fundamentals: Utilizing shebang (#!/bin/bash), user-defined variables, and command-line arguments ($1, $2, $#).

Control Flow & Logic:

Conditions & Extended Test Operators: if-elif-else blocks combined with powerful string, numeric, and file test operators:

String Operators: = (equal), != (not equal), -z (checks if a string is null/empty).

Numeric Operators: -eq (equal), -ne (not equal), -gt (greater than), -lt (less than), -ge (greater than or equal), -le (less than or equal).

File & Logical Operators: -f (checks if file exists), -d (checks if directory exists), ! (logical NOT operator used to invert conditions, e.g., if [ ! -d "/backup" ]).

Loops: Iterating through data sets using for loops and conditional processing with while loops.

Functions: Reusable blocks of code that accept arguments and return exit codes.

Error Handling: Capturing exit statuses ($?) and implementing safeguards to prevent cascading script failures.

Cron Jobs (crontab): Automated job scheduling utility using the 5-field cron syntax (Minute Hour Day Month Weekday) for recurring background tasks.


Day 13: System Performance & Monitoring
Core Concepts & Commands
top / htop: Real-time, interactive monitoring utilities for tracking live CPU and RAM consumption by process.

df -h: Displays available disk space across file systems in an easy-to-read human format.

free -m: Reports total, used, and available system memory (RAM) in megabytes.

ps & kill:

ps aux: Snapshot of all running system processes.

kill <PID> / kill -9 <PID>: Gracefully or forcefully terminates misbehaving or hung processes.

ss -tuln: Modern socket statistics tool used to inspect active network connections and listening TCP/UDP ports.

systemctl: Manages systemd services (status, start, stop, enable) to ensure core infrastructure applications run dependably.


Real-Time Scenarios Practised (Hands-On Labs)
1. Automated Disk Space Log Aggregator: Built a custom shell script to capture disk utilisation metrics (df -h) and append timestamped logs into a dedicated storage file.

2. Real-Time Service Health Checker: Implemented conditional logic to verify whether critical system and networking services were active and operational.

3. Cron Job Infrastructure Automation: Scheduled background jobs using precise cron expressions to automate execution intervals without manual intervention.

4. Complete Server Health & Resource Dashboard: Combined CPU/RAM tracking, disk checking, and systemd service status validation into a single automated diagnostic script with log management.


