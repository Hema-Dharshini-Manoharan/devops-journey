# Bash Scripting Notes

Script location: `scripts/health-check.sh`. It prints a server health report.

## 1. Commands used

| Command / syntax | What it does |
|---|---|
| `nano file` | Opens a simple terminal text editor (save: Ctrl+O, Enter. Exit: Ctrl+X) |
| `#!/bin/bash` | Shebang, the first line. Tells Linux which program runs the file |
| `# text` | A comment, ignored by the shell |
| `echo "text"` | Prints text |
| `echo` (empty) | Prints a blank line, only for readability |
| `$(command)` | Runs a command and inserts its output, e.g. `$(hostname)` |
| `chmod +x file` | Makes the file executable |
| `./scripts/health-check.sh` | Runs the script from the current folder |
| `hostname` | Shows the server name |
| `date` | Shows the current date and time |
| `uptime -p` | Shows how long the system has been running, in a readable form |
| `df -h /` | Disk usage of the root disk in human-readable sizes |
| `free -h` | Memory and swap usage |
| `ps aux --sort=-%mem \| head -6` | Top 5 memory-using processes (plus the header line) |
| `w` | Who is logged in and what they are doing |
| `top -bn1 \| head -15` | One-time snapshot of system load, not a live screen |

Flow: edit script > run it > `git diff` > `git add` > `git commit` > `git push`

## 2. Understanding `ps aux --sort=-%mem | head -6`

- `ps` = process status, lists running programs.
- `a` = all users, `u` = user-oriented format (shows %CPU and %MEM), `x` = include background processes with no terminal.
- `--sort=-%mem` = sort by memory. The `-` means highest first.
- `|` (pipe) = send the output of the left command into the right command.
- `head -6` = keep only the first 6 lines (1 header + 5 processes).
- Key columns: PID (process ID, needed for `kill`), %CPU, %MEM, RSS (real memory in KB), STAT (S sleeping, R running, Z zombie), COMMAND.
- Variations:
  - `ps aux --sort=-%cpu | head -6` gives the top CPU users.
  - `ps aux | grep [n]ginx` finds nginx processes. The brackets stop grep from matching itself.
  - `pgrep -a nginx` also finds nginx processes.
  - `ps aux | wc -l` counts all processes.

## 3. Doubts and answers

**Q: Why use an empty `echo` between sections?**
- It prints a blank line so each section is separated visually. It has no effect on the data.

**Q: Why did Git show `mode change 100644 => 100755`?**
- Git tracks the executable permission as well. I committed the script first and ran `chmod +x` later, so the next commit recorded the permission change.

**Q: Why use `df -h /` instead of `df -h`?**
- On WSL, `df -h` lists many virtual mounts and makes the report noisy. `df -h /` shows only the root disk. On a real server, 90% or more used is the warning sign.

**Q: Why not use `top -c` in a script?**
- `top` is built to run live and refresh, so it is not suitable for a report. `top -bn1` (batch mode, 1 iteration) prints a single snapshot. For only the load average, `uptime` is enough.

**Q: `ps -aux` or `ps aux`?**
- Use `ps aux`. The dash version works but mixes two option styles.

**Q: How do I know if nginx is running?**
- `ps aux | grep nginx` only showed the grep command itself, so nginx was not running in this WSL.

## 4. Mistakes and lessons

- Run `chmod +x` before the first commit of a script, so the permission is saved from the start.
- Read the output of `git diff` before committing to catch noise like extra mounts or interactive commands.
- Scripts need non-interactive commands. Anything that waits for a keypress or refreshes the screen does not belong in them.
- Run the script after every edit, then commit only when it works.
