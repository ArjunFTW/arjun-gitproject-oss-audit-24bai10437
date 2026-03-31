# Git Audit - Script Execution Outputs

This document contains simulated terminal outputs for the 5 audit scripts.

---

## 1. System Identity Report (`01-identify.sh`)
```bash
Arjun@ubuntu-server:~/Git$ ./01-identify.sh
================================================================================
                   Git AUDIT - SYSTEM IDENTITY                    
================================================================================
Linux Distribution: Ubuntu 22.04.3 LTS
Kernel Version:     5.15.0-89-generic
Current User:       Arjun
Home Directory:     /home/Arjun
System Uptime:      up 2 hours, 45 minutes
Current Date/Time:  Tue Mar 31 2026 11:24:36 GMT+0000 (Coordinated Universal Time)
--------------------------------------------------------------------------------
Message: This system runs on Open Source software, providing freedom to study, change, and distribute.
================================================================================
```
---

## 2. FOSS Package Inspector (`02-packages.sh`)
```bash
Arjun@ubuntu-server:~/Git$ ./02-packages.sh
================================================================================
                   Git AUDIT - PACKAGE INSPECTOR                 
================================================================================
Status: git is INSTALLED on this Debian/Ubuntu system.
Version: 2.25.1
--------------------------------------------------------------------------------
FOSS Philosophy Notes:
 - Git: Git is a free and open source distributed version control system.
 - Linux: Linux is a free and open-source operating system.
 - Vim: Vim is a free and open-source text editor.
 - Firefox: Firefox is a free and open-source web browser.
================================================================================
```
---

## 3. Disk and Permission Auditor (`03-auditor.sh`)
```bash
Arjun@ubuntu-server:~/Git$ ./03-auditor.sh
================================================================================
                   Git AUDIT - DIRECTORY AUDITOR                   
================================================================================
/etc
4096 drwxr-xr-x root
/var/log
4096 drwxr-xr-x root
/home
4096 drwxr-xr-x root
/usr/bin
4096 drwxr-xr-x root
/usr/local/bin
4096 drwxr-xr-x root
/usr/share/git
4096 drwxr-xr-x root
/usr/lib/git-core
4096 drwxr-xr-x root
================================================================================
```
---

## 4. Log File Analyzer (`04-logs.sh`)
```bash
Arjun@ubuntu-server:~/Git$ ./04-logs.sh /var/log/syslog error
================================================================================
                   Git AUDIT - LOG FILE ANALYZER                   
================================================================================
Found 10 occurrences of 'error' in /var/log/syslog.
Mar 31 11:20:00 ubuntu-server systemd[1]: Started Session 14 of user Arjun.
Mar 31 11:20:00 ubuntu-server systemd[1]: Started Session 15 of user Arjun.
Mar 31 11:20:00 ubuntu-server systemd[1]: Started Session 16 of user Arjun.
Mar 31 11:20:00 ubuntu-server systemd[1]: Started Session 17 of user Arjun.
Mar 31 11:20:00 ubuntu-server systemd[1]: Started Session 18 of user Arjun.
================================================================================
```
---

## 5. Open Source Manifesto Generator (`05-manifesto.sh`)
```bash
Arjun@ubuntu-server:~/Git$ ./05-manifesto.sh
================================================================================
                   Git AUDIT - MANIFESTO GENERATOR                   
================================================================================
What is your name? Arjun
What is your favorite open-source project? Git
What do you think is the most important aspect of open-source software? Freedom
My name is Arjun, and I believe in the power of open-source software. My favorite project is Git, and I think Freedom is the most important aspect of open-source software.
Manifesto saved to Arjun.txt
================================================================================
```