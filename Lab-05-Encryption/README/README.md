# Lab 5 – Encryption, Hashing and PKI

## 1. Project Overview

This lab explores the practical use of hashing, file encryption and Public Key Infrastructure (PKI) using Ubuntu Server and Windows 11.

The purpose was to understand how hashing verifies data integrity, how encryption protects sensitive information at rest, and how digital certificates establish trust for secure HTTPS communication.

## 2. Technologies and Tools Used

- Ubuntu Server
- Windows 11
- OpenSSL
- Apache2 Web Server
- SHA-256
- MD5
- AES-256-CBC
- X.509 Certificates
- Linux command line
- Windows Certificate Manager (`certmgr.msc`)

## 3. Lab Environment

The practical work was performed using two virtual machines:

- **Ubuntu Server:** Used for hashing, file encryption, certificate generation and Apache HTTPS configuration.
- **Windows 11:** Used to import the certificate into the Trusted Root Certification Authorities store and test HTTPS access.

## 4. Lab Objectives

- Generate file hashes using SHA-256 and MD5.
- Observe how modifying a file changes its hash.
- Encrypt and decrypt a file using OpenSSL and AES-256-CBC.
- Generate a self-signed X.509 certificate.
- Import a certificate into the Windows trusted root store.
- Configure Apache to use SSL/TLS.
- Test HTTPS communication from Windows 11 to Ubuntu Server.

## 5. Practical Implementation

### Part 1 – Ubuntu Server: Hashing and File Encryption

**Step 1: Hash a File**

Created a test file containing confidential report text.

Generated SHA-256 and MD5 hashes using:

```bash
sha256sum report.txt
md5sum report.txt
```

Modified the file and generated the hashes again to observe how a small content change produces a different hash.

**Step 2: Encrypt a File with OpenSSL**

Encrypted the report using AES-256-CBC:

```bash
openssl enc -aes-256-cbc -salt -in report.txt -out report.enc -k StrongPass123
```

Attempted to read the encrypted file using:

```bash
cat report.enc
```

The encrypted output was not readable as ordinary text.

Decrypted the file:

```bash
openssl enc -d -aes-256-cbc -in report.enc -out report_decrypted.txt -k StrongPass123
cat report_decrypted.txt
```

This demonstrated how encryption protects stored information and how the original content can be recovered using the correct password.

**Step 3: Generate a Self-Signed Certificate**

Generated a 2048-bit RSA private key:

```bash
openssl genrsa -out myCA.key 2048
```

Created a self-signed X.509 certificate:

```bash
openssl req -x509 -new -nodes -key myCA.key -sha256 -days 365 -out myCA.pem
```

Copied the certificate to the Windows 11 virtual machine for trust testing.

### Part 2 – Windows 11: PKI and Certificates

**Step 4: Import the Certificate**

Opened Windows Certificate Manager:

```text
certmgr.msc
```

Navigated to:

**Trusted Root Certification Authorities → Certificates**

Imported the `myCA.pem` certificate to test certificate trust in Windows.

### Part 3 – Ubuntu Server: Apache HTTPS Configuration

**Step 5: Configure Apache for HTTPS**

Installed Apache2 and enabled the SSL module and default SSL site:

```bash
sudo apt install -y apache2
sudo a2enmod ssl
sudo a2ensite default-ssl
```

Created an SSL directory and copied the certificate and private key:

```bash
sudo mkdir /etc/apache2/ssl
sudo cp myCA.key /etc/apache2/ssl/
sudo cp myCA.pem /etc/apache2/ssl/
```

Edited the Apache SSL virtual host configuration:

```bash
sudo nano /etc/apache2/sites-available/default-ssl.conf
```

Configured Apache to use the certificate and private key:

```apache
SSLEngine on

SSLCertificateFile /etc/apache2/ssl/myCA.pem
SSLCertificateKeyFile /etc/apache2/ssl/myCA.key
```

Configured TLS protocol and cipher settings in the virtual host.

Restarted Apache:

```bash
sudo systemctl restart apache2
```

From Windows 11, accessed the Ubuntu web server using:

```text
https://<Ubuntu-IP>/
```

## 6. Verification and Results

The lab exercises demonstrated the following:

- SHA-256 and MD5 can generate hashes for file integrity comparison.
- Changing file contents changes the resulting hash.
- AES-256-CBC encryption makes the original file contents unreadable without decryption.
- OpenSSL can decrypt the file using the correct password.
- A self-signed X.509 certificate can be generated and imported into Windows.
- Apache can be configured to provide HTTPS using a certificate and private key.

**Note:** The results above describe the practical exercises and intended verification. Successful HTTPS trust and hostname validation should only be claimed if the browser test confirmed them.

## 7. Evidence and Screenshots

Screenshots can be included to demonstrate:

- SHA-256 and MD5 hash generation.
- Hash changes after modifying the file.
- Encrypted file output.
- Successful file decryption.
- OpenSSL private key and certificate generation.
- Certificate import into Windows.
- Apache SSL configuration.
- HTTPS access from Windows 11.

## 8. Skills Demonstrated

- File integrity verification.
- Hashing with SHA-256 and MD5.
- File encryption and decryption.
- OpenSSL command-line usage.
- AES-256-CBC encryption.
- RSA private key generation.
- X.509 certificate generation.
- Windows certificate management.
- Apache HTTPS configuration.
- Understanding of data at rest and data in transit.

## 9. Relevance to SOC Level 1

These skills are relevant to SOC Level 1 because analysts need to understand how organisations protect sensitive information and verify its integrity.

Understanding hashing helps analysts recognise how file hashes can be used to identify files and compare suspicious files against known indicators.

Understanding encryption helps analysts recognise the importance of protecting sensitive information stored on systems and transmitted across networks.

Knowledge of certificates and HTTPS also helps analysts understand certificate trust, secure web communication and potential certificate-related security warnings.

## 10. Conclusion

This lab provided practical experience with hashing, file encryption and Public Key Infrastructure using Ubuntu Server and Windows 11.

It demonstrated how hashing can be used to verify file integrity, how AES-256-CBC encryption protects stored information, and how certificates support trust in HTTPS communication.

These concepts form an important foundation for understanding data protection, secure communications and security monitoring in a SOC environment.