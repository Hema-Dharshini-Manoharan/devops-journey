# Day 1 - Dec 15, 2026

Goal: Transition from SysAdmin to DevOps in 6 months.
Environment: Windows 11 + WSL Ubuntu 24.04

## 1. User setup (done as root)

| Command | What it does |
|---|---|
| `adduser devops` | Creates a new normal user with a home directory |
| `usermod -aG sudo devops` | Adds the user to the sudo group (admin rights when needed) |
| `su - devops` | Switches to that user with a full login environment |
| `whoami` | Shows the current user |
| `id` | Shows user ID and group memberships |
| `who` / `w` | Shows who is logged in (`w` also shows what they are doing) |
| `uname` | Shows the OS kernel name (Linux) |

Why: never practise as root. One wrong command can break everything.

## 2. Git configuration

| Command | What it does |
|---|---|
| `git config --global user.name "NAME"` | Sets the name on my commits |
| `git config --global user.email "EMAIL"` | Sets the email on my commits |
| `git config --global init.defaultBranch main` | New repos start on `main` |
| `git config --list` | Shows all current Git settings |

## 3. SSH key for GitHub

| Command | What it does |
|---|---|
| `ls -la ~/.ssh/` | Lists hidden files in the SSH folder |
| `ssh-keygen -t ed25519 -C "EMAIL"` | Generates a key pair (private + public) |
| `cat ~/.ssh/id_ed25519.pub` | Prints the PUBLIC key to paste into GitHub |
| `ssh -T git@github.com` | Tests the SSH connection to GitHub |

- Private key (`id_ed25519`) stays on my laptop and is never shared.
- Public key (`id_ed25519.pub`) goes into GitHub: Settings > SSH and GPG keys.
- The `-rw-------` permission on the private key means only I can read it.

## 4. Git workflow (first repo)

| Command | What it does |
|---|---|
| `mkdir devops-journey` / `cd devops-journey` | Creates and enters the project folder |
| `git init -b main` | Turns the folder into a Git repo on branch `main` |
| `echo "text" > file` | Writes text to a file (overwrites it) |
| `echo "text" >> file` | Appends text to a file |
| `git status` | Shows what changed and what is staged |
| `git add .` / `git add FILE` | Stages everything / one file for the next commit |
| `git commit -m "message"` | Saves a snapshot with a message |
| `git remote add origin URL` | Links my local repo to the GitHub repo |
| `git remote -v` | Shows the linked remote URLs |
| `git push -u origin main` | First upload, and remembers the link |
| `git push` | Uploads new commits |

Flow: edit > `git add` > `git commit` > `git push`

## 5. Mistakes and lessons

- `su -devops` and `su- devops` failed. The correct form is `su - devops` (spaces matter).
- `ssh-keygen -c` failed. Options are case-sensitive: `-C` is the comment.
- `git push` said "Repository not found" because I had not created the empty repo on GitHub yet. Create the repo first, then push.
- `#devops-journey` did not render as a heading. Markdown needs a space: `# devops-journey`.
- `>` overwrites a file, `>>` appends. Be careful with `>`.
- Always run `git status` before committing.

## 6. My doubts and answers

**Q: What is Git and what is GitHub?**
- Git is a version control tool on my laptop. It tracks every change as a commit so I can go back to any earlier version.
- GitHub is a website that hosts Git repos online. Git = the tool, GitHub = the remote storage and collaboration site.

**Q: Why start DevOps with Git?**
- Terraform, Ansible, Dockerfiles, Kubernetes YAML and pipelines are all text files stored in Git.
- CI/CD pipelines start when code is pushed to Git.
- My GitHub repo works as my portfolio.

**Q: Do I need GitHub Desktop?**
- No. It does the same thing with buttons. Servers and CI runners have no GUI, so I use command-line Git inside WSL.

**Q: Does DevOps work on Windows, Mac and Linux?**
- Yes. The tools run on all three, but most DevOps targets (cloud servers, containers, Kubernetes) are Linux. On Windows I use WSL.

**Q: Why not work as root?**
- Root can change or delete anything without warning. I practise as a normal user (`devops`) and use `sudo` only when needed.

**Q: Is it safe to add an SSH key to GitHub?**
- Yes, if I add the PUBLIC key (`.pub`). It is like a lock I give GitHub.
- The PRIVATE key never leaves my laptop. Never share it or commit it.

**Q: `git init` vs `git clone`?**
- `git init` turns a local folder into a repo. I then link it to GitHub with `git remote add origin`.
- `git clone` downloads an existing GitHub repo and links it automatically.

**Q: Why did `git push` say "Repository not found"?**
- The repo did not exist on GitHub yet. Create the empty repo on the website first, then push.

**Q: `>` vs `>>`?**
- `>` overwrites the file. `>>` appends to the end. Be careful with `>`.

**Q: `git add .` vs `git add FILE`?**
- `git add FILE` stages one file, `git add .` stages everything changed.
- Prefer `git add FILE` for small focused commits. Always run `git status` first so I don't commit secrets by accident.

**Q: Why do README files end with `.md`?**
- `.md` means Markdown. GitHub renders it with headings, bullets, bold and code blocks.
- `README.md` is shown automatically as the front page of a repo.
- Git itself does not care about extensions, so `.txt` also works. I use `.md` for notes I want to read on GitHub.

**Q: Why `.gitkeep`?**
- Git does not track empty folders. A placeholder file makes the folder non-empty.
- `.gitkeep` is only a naming convention. Any file would work.
