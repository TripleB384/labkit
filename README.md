# labkit

Hands-on practice labs for **CompTIA Linux+ (XK0-006)**.

Every script only creates **fake practice data** (made-up companies, users and files). Run them in a throwaway Linux VM, never on a computer you care about.

## Fastest way: one paste (Unit 2)

Type or paste this once in the VM terminal:

```bash
curl -sL https://raw.githubusercontent.com/TripleB384/labkit/main/go | bash
```

It downloads the kit, installs the `pp` lab helper, and builds the Unit 2 practice files. Then:

| Command | What it does |
|---|---|
| `pp 10` | start lesson 10 (or 11 to 15), with fresh practice files |
| `pp` | show the step you're on, right in the terminal |
| `pp check` | check your work, then show the next step |
| `pp next` / `pp back` | move without checking |
| `pp list` | every step, with a check mark on the ones you did |
| `pp quiz` | hide commands so you type them from memory (`pp quiz off` to undo) |
| `pp stuck` | common problems and fixes |

## Get the kit by hand (type this in the VM terminal)

With git:

```bash
sudo apt install -y git
git clone https://github.com/TripleB384/labkit ~/labkit
```

Without git:

```bash
cd ~ && curl -sL https://github.com/TripleB384/labkit/archive/main.tar.gz | tar xz && mv labkit-main labkit
```

Get the newest version later: `cd ~/labkit && git pull`

Check the VM can run the labs: `bash ~/labkit/check.sh`

## Set up a lab

Start with Unit 1 and go in order. Set up once per unit (run it again any time to reset):

| Lessons | Command | What it makes |
|---|---|---|
| 1–4 (shell, text tools, devices) | `bash ~/labkit/u1.sh` | `~/linuxlab` with fake logs, a customer list and a config file |
| 5–9 (partitions, RAID, LVM, mounts, filesystems) | `sudo bash ~/labkit/u1-disks.sh` then `source /tmp/disks.env` | Five fake 300 MB disks (loop devices). VM only. |
| Reset the storage labs | `sudo bash ~/labkit/u1-clean.sh` | Removes the fake disks, RAID array, LVM pool and lab fstab lines |
| 10–15 (files, users, processes, packages, systemd, containers) | `bash ~/labkit/u2.sh` | `~/linuxlab2` with fake employees, a fake app, unit files and a Containerfile |

Run any setup again to reset it.

## Lab steps

Each lesson's steps, commands and expected output are in `steps/`:

```bash
less ~/labkit/steps/l10.txt
```

Inside `less`: arrow keys scroll, `/word` searches, `q` quits.
To copy a command inside the VM terminal: select it with the mouse, then `Ctrl+Shift+C`, and paste with `Ctrl+Shift+V`.

| File | Lesson | Objective |
|---|---|---|
| l01 | Redirection & Pipes | 1.5 |
| l02 | Text Tools & Regex | 1.5 |
| l03 | Shell Skills & Editors | 1.5 |
| l04 | Devices, Modules & initrd | 1.2 |
| l05 | Partitions | 1.3 |
| l06 | RAID | 1.3 |
| l07 | LVM | 1.3 |
| l08 | Mounting & fstab | 1.3 |
| l09 | Filesystems & Inodes | 1.3 |
| l10 | Files & Directories | 2.1 |
| l11 | Users & Groups | 2.2 |
| l12 | Processes & Jobs | 2.3 |
| l13 | Software & Packages | 2.4 |
| l14 | systemd | 2.5 |
| l15 | Containers | 2.6 |
