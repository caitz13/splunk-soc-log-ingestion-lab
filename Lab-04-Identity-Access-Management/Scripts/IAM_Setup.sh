#Authentication (Linux Accounts)
sudo adduser analyst1
sudo adduser admin1

#Elevated privileges (add to sudo group)
sudo usermod -aG sudo admin1

#Verify authentication(windows)
ssh analyst1@<Ubuntu-IP>
ssh admin1@<Ubuntu-IP>

#Authorization (File Permissions)
sudo mkdir /secure-reports
sudo chown admin1:admin1 /secure-reports
sudo chmod 700 /secure-reports

#Accounting (Audit Logging)
sudo apt install auditd -y
sudo auditctl -w /secure-reports -p rwxa -k secureaccess

#View logs
sudo ausearch -k secureaccess

#MFA (Linux + Google Authenticator)
sudo apt install libpam-google-authenticator -y
sudo google-authenticator

#Configure PAM for SSH MFA
sudo nano /etc/pam.d/sshd
auth required pam_google_authenticator.so


#Edit SSH config
sudo nano /etc/ssh/sshd_config
ChallengeResponseAuthentication yes

#Restart SSH
sudo systemctl restart ssh








