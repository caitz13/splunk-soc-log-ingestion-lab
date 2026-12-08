# Lab 4 -- Identity and Access Management (IAM)

## Overview

This lab demonstrates how Identity and Access Management (IAM) controls
are used to manage user identities, restrict access to resources, record
system activity and strengthen authentication.

The practical exercises focus on Linux user accounts, SSH
authentication, directory permissions, audit logging with `auditd` and
Multi-Factor Authentication (MFA) using Google Authenticator.

## Lab environment

  Component                           Technology
  ----------------------------------- ------------------------------------------
  Authentication and logging server   Ubuntu Server 26.04.1 LTS
  User workstation                    Windows 11
  Remote access                       OpenSSH
  Access control                      Linux users, groups and file permissions
  Accounting and auditing             auditd
  MFA                                 Google Authenticator PAM module
  Virtualisation                      Oracle VirtualBox

## Learning objectives

-   Create and manage Linux user accounts.
-   Distinguish between standard and administrator privileges.
-   Authenticate to an Ubuntu server from Windows using SSH.
-   Apply Linux directory ownership and permissions.
-   Use auditd to monitor activity on a restricted directory.
-   Search audit records using `ausearch`.
-   Configure PAM-based Multi-Factor Authentication for SSH.
-   Understand how Authentication, Authorization and Accounting (AAA)
    work together.

## Repository contents

  -----------------------------------------------------------------------
  Path                                Purpose
  ----------------------------------- -----------------------------------
  `README.md`                         Lab overview, setup, procedures and
                                      results

  `Scripts/iam_setup.sh`              Bash script file for IAM lab setup
                                      commands, if used

  `Screenshots/`                      Evidence of user creation, access
                                      testing, auditd configuration and
                                      MFA setup
  -----------------------------------------------------------------------

## 1. Ubuntu -- Authentication

Authentication verifies the identity of a user attempting to access a
system.

### 1.1 Create Linux users

On Ubuntu Server, create the two accounts:

``` bash
sudo adduser analyst1
sudo adduser admin1
```

The accounts have different roles:

-   `analyst1` -- standard user.
-   `admin1` -- administrator account.

Add `admin1` to the `sudo` group:

``` bash
sudo usermod -aG sudo admin1
```

### 1.2 Test SSH authentication

From the Windows 11 workstation, connect to Ubuntu using SSH:

``` powershell
ssh analyst1@10.0.0.21
ssh admin1@10.0.0.21
```

Enter the password for the account being tested.

**Purpose:** Demonstrate that users authenticate to the Ubuntu server
using their individual Linux credentials.

## 2. Ubuntu -- Authorization

Authorization determines which resources an authenticated user is
permitted to access.

### 2.1 Create a restricted directory

On Ubuntu Server, create `/secure-reports` and assign ownership to
`admin1`:

``` bash
sudo mkdir /secure-reports
sudo chown admin1:admin1 /secure-reports
sudo chmod 700 /secure-reports
```

The `700` permission gives the directory owner full access while denying
access to other users.

### 2.2 Test directory access

Test access using each account:

-   Log in as `analyst1` and attempt to enter `/secure-reports`. Access
    should be denied.
-   Log in as `admin1` and enter `/secure-reports`. Access should be
    allowed.

**Purpose:** Demonstrate how Linux ownership and permissions enforce
authorization after a user has authenticated.

## 3. Ubuntu -- Accounting with auditd

Accounting records activity so that actions can be reviewed and
investigated.

### 3.1 Install auditd and configure a watch

Install the audit service:

``` bash
sudo apt install auditd -y
```

Add a watch rule for `/secure-reports`:

``` bash
sudo auditctl -w /secure-reports -p rwxa -k secureaccess
```

The rule monitors:

-   `r` -- read activity.
-   `w` -- write activity.
-   `x` -- execute activity.
-   `a` -- attribute changes.

The key `secureaccess` identifies matching audit records.

Verify that the rule is loaded:

``` bash
sudo auditctl -l
```

### 3.2 Generate and search for activity

Try accessing `/secure-reports` as both users. To generate a test write
event, create a file:

``` bash
sudo touch /secure-reports/audit-test.txt
```

Search for matching records:

``` bash
sudo ausearch -k secureaccess -i
```

**Purpose:** Demonstrate how auditd records activity associated with a
monitored directory and how an administrator can search those records.

### 3.3 Audit logging note

Auditd must be running and able to write to its log storage for events
to be recorded. During this lab, the Ubuntu root filesystem reached 99%
usage and auditd suspended logging. The root logical volume was expanded
from 19 GB to approximately 38 GB using the existing free LVM space.

The audit rule being loaded does not, by itself, prove that events were
recorded. Verify the audit service status, audit status and search
results after generating a new test event.

## 4. Ubuntu -- Multi-Factor Authentication (MFA)

MFA adds another verification step to a login.

In this lab:

-   Linux account password -- something the user knows.
-   Authenticator application code -- something the user has.

### 4.1 Install Google Authenticator

Install the PAM module:

``` bash
sudo apt install libpam-google-authenticator -y
```

Run the setup for the Linux account that will use MFA:

``` bash
google-authenticator
```

Follow the prompts and scan the QR code using an authenticator
application. Keep the secret key and recovery codes private.

### 4.2 Configure PAM for SSH

Open the SSH PAM configuration:

``` bash
sudo nano /etc/pam.d/sshd
```

Add the Google Authenticator module to the authentication section:

``` text
auth required pam_google_authenticator.so
```

Save the file and exit Nano.

### 4.3 Configure SSH

Edit the SSH server configuration:

``` bash
sudo nano /etc/ssh/sshd_config
```

The lab instructions use:

``` text
ChallengeResponseAuthentication yes
```

OpenSSH versions differ. On newer versions, check whether
`KbdInteractiveAuthentication yes` is the supported setting for
keyboard-interactive authentication. PAM must also be enabled for the
PAM-based MFA configuration.

Validate the SSH configuration before restarting the service:

``` bash
sudo sshd -t
```

If validation succeeds, restart SSH:

``` bash
sudo systemctl restart ssh
```

Keep an existing SSH session open while testing the new configuration.

### 4.4 Test MFA from Windows 11

Open a new PowerShell or Windows Terminal session and connect to Ubuntu:

``` powershell
ssh admin1@10.0.0.21
```

Complete the password and authenticator-code prompts.

**Purpose:** Demonstrate how MFA adds a second authentication factor to
an SSH login.

## 5. AAA framework summary

  Concept          Lab demonstration
  ---------------- ------------------------------------------------
  Authentication   Linux accounts and SSH login
  Authorization    Ownership and permissions on `/secure-reports`
  Accounting       auditd monitoring and `ausearch`
  MFA              Linux password and Google Authenticator code

## 6. Evidence and screenshots

The `Screenshots/` folder contains evidence captured during the
practical exercises, including:

-   Creating Linux users.
-   Testing directory access as `admin1` and `analyst1`.
-   Checking audit activity.
-   Installing auditd.
-   Installing Google Authenticator.
-   Configuring PAM for SSH MFA.
-   Editing the SSH configuration.
-   Testing SSH logins from Windows 11.

Screenshots should demonstrate the relevant command or configuration and
its result. Do not include passwords, authenticator QR codes, OTP
secrets or recovery codes.

## 7. Completion and verification

The lab demonstrates the intended IAM concepts when:

-   Both Linux accounts have been created.
-   `admin1` has sudo privileges.
-   Both users have been tested through SSH.
-   `analyst1` is denied access to `/secure-reports`.
-   `admin1` can access `/secure-reports`.
-   The `secureaccess` audit rule is loaded.
-   A new test event is recorded and returned by `ausearch`.
-   The PAM and SSH MFA configuration is validated.
-   A new SSH login successfully requests the configured authentication
    factors.

------------------------------------------------------------------------

**Lab:** 04 -- Identity and Access Management (IAM)
