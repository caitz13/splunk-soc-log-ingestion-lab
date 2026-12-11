# Lab 7 – Sensitive Data Protection: Simulating DLP

## 1. Project Overview

This lab explores the practical implementation of a basic Data Loss Prevention (DLP) system using Python Flask, Ubuntu Server and Windows 11.

The purpose was to understand how DLP systems identify sensitive information before it is transmitted, using predefined detection patterns and rules.

A basic DLP server was created on Ubuntu to inspect information submitted from Windows 11 through HTTP POST requests. The server detects Social Security Number (SSN) patterns and potential credit card numbers using regular expressions and the Luhn algorithm.

## 2. Technologies and Tools Used

- Ubuntu Server
- Windows 11
- Python 3
- Flask
- Regular Expressions (Regex)
- JSON
- PowerShell
- HTTP POST Requests
- Luhn Algorithm

## 3. Lab Environment

The practical work was performed using two virtual machines:

- **Ubuntu Server:** Used to install Flask, create and run the DLP server, and inspect submitted information.
- **Windows 11:** Used to send test information to the Ubuntu DLP server through PowerShell.

The two virtual machines communicate over the local network using the Ubuntu server's IP address and port 5000.

## 4. Lab Objectives

- Understand the purpose of Data Loss Prevention (DLP).
- Create a basic DLP server using Python and Flask.
- Identify sensitive information using regular expressions.
- Understand PII and CHD detection.
- Use the Luhn algorithm to validate potential credit card numbers.
- Implement sensitive information masking.
- Test allowed and blocked requests.
- Understand training mode and normal enforcement mode.

## 5. Practical Implementation

### Part 1 – Ubuntu Server: Install and Configure the DLP Server

**Step 1: Install Flask**

Updated the Ubuntu package list and installed Flask:

```bash
sudo apt update
sudo apt install -y python3-flask
```

**Step 2: Create the DLP Server**

Created the Python application:

```bash
nano dlp_server.py
```

Implemented the DLP server using Flask, Python regular expressions and JSON.

The server was configured with two detection patterns:

- **SSN Detection:** Identifies numbers matching the format `123-45-6789`.
- **Credit Card Detection:** Identifies potential credit card numbers containing 13–16 digits.

The Luhn algorithm was implemented to perform an additional mathematical checksum check on potential credit card numbers.

Additional functions were configured to extract submitted information, detect sensitive patterns and mask detected SSNs and credit card numbers.

**Step 3: Start the DLP Server**

Started the Flask application:

```bash
python3 dlp_server.py
```

The server displayed:

```text
Running on http://0.0.0.0:5000
```

### Part 2 – Windows 11: Test DLP Detection

**Step 4: Configure the Server URL**

Opened PowerShell and configured the Ubuntu server address:

```powershell
$server = 'http://10.0.0.21:5000/upload?noerror=1'
```

The URL uses `noerror=1` to enable training mode.

**Step 5: Test Allowed and Blocked Information**

Submitted ordinary information:

```powershell
Invoke-RestMethod -Uri $server -Method POST -ContentType 'text/plain; charset=utf-8' -Body 'Hello World'
```

Expected result: Allowed (HTTP 200).

Submitted a fictional SSN:

```powershell
Invoke-RestMethod -Uri $server -Method POST -ContentType 'text/plain; charset=utf-8' -Body 'User SSN: 123-45-6789'
```

Expected result: Blocked as PII, with the SSN masked in the response. Training mode returns HTTP 200.

Submitted a fictional credit card test number:

```powershell
Invoke-RestMethod -Uri $server -Method POST -ContentType 'text/plain; charset=utf-8' -Body 'Card: 4111 1111 1111 1111'
```

Expected result: Blocked as CHD after passing the regular expression and Luhn checks.

### Part 3 – Additional DLP Testing

Performed additional exercises to understand how the detection rules behave under different conditions.

Tests included:

- Submitting different SSN formats to observe which patterns are detected.
- Testing valid and invalid credit card checksums.
- Detecting sensitive information embedded within ordinary sentences.
- Submitting messages containing multiple types of sensitive information.
- Testing empty submissions.
- Switching off training mode to observe normal enforcement behaviour.

To test normal enforcement mode, removed the training parameter:

```powershell
$server = 'http://192.168.0.39:5000/upload'
```

Submitted an SSN test again.

Expected result: HTTP 403 Forbidden when sensitive information is detected.

## 6. Verification and Results

The lab exercises demonstrated the following:

- The Flask application runs as a basic DLP server on Ubuntu.
- Windows 11 can submit information through HTTP POST requests.
- Regular expressions identify information matching predefined sensitive data patterns.
- The Luhn algorithm performs additional credit card checksum validation.
- SSNs are identified as Personally Identifiable Information (PII).
- Credit card numbers passing the configured checks are identified as Cardholder Data (CHD).
- Detected sensitive information is masked in the server response.
- Training mode returns HTTP 200 even when information is marked as blocked.
- Normal enforcement mode returns HTTP 403 for detected sensitive information.

The exercises also demonstrated that pattern-based detection has limitations, as information that does not match the configured rules may go undetected.

## 7. Evidence and Screenshots

Screenshots can be included to demonstrate:

- Flask installation on Ubuntu.
- DLP server creation and configuration.
- Flask server running on port 5000.
- Successful PowerShell connection to Ubuntu.
- Allowed information submission.
- SSN detection and masking.
- Credit card detection.
- Training mode and normal enforcement mode results.

## 8. Skills Demonstrated

- Data Loss Prevention (DLP) fundamentals.
- Python Flask server configuration.
- Regular expressions and pattern matching.
- PII and CHD detection.
- Luhn checksum validation.
- Sensitive information masking.
- HTTP POST request handling.
- PowerShell testing.
- HTTP status code interpretation.
- Basic security policy enforcement.

## 9. Relevance to SOC Level 1

These skills are relevant to SOC Level 1 because analysts need to understand how organisations protect sensitive information and prevent data exposure.

Understanding PII and CHD detection helps analysts recognise sensitive information and investigate potential data leakage incidents.

Knowledge of regular expressions, pattern matching and DLP enforcement also provides a foundation for understanding how security systems identify and respond to potential data protection violations.

## 10. Conclusion

This lab provided practical experience with a simulated Data Loss Prevention system using Ubuntu Server, Windows 11, Python and Flask.

It demonstrated how sensitive information can be identified through predefined patterns, how the Luhn algorithm provides additional credit card number validation, and how masking helps protect detected information.

The practical exercises also demonstrated the difference between DLP training mode and normal enforcement mode.

These concepts provide an important foundation for understanding sensitive data protection and data loss prevention in a SOC environment.