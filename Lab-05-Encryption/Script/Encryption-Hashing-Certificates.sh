#Creating A Test File
echo "Confidential Report for CySA+ Lab" > report.txt


#Generate hashes
sha256sum report.txt
md5sum report.txt

#Encrypting the file with AES-256
openssl enc -aes-256-cbc -salt -in report.txt -out report.enc -k StrongPass123


#Trying to open the encrypted file
cat report.enc


#Decrypting it back
openssl enc -d -aes-256-cbc -in report.enc -out report_decrypted.txt -k StrongPass123
cat report_decrypted.txt


#Generating a private key
openssl genrsa -out myCA.key 2048


#Creating a certificate
openssl req -x509 -new -nodes -key myCA.key -sha256 -days 365 -out myCA.pem


#creating a HTTP Server
sudo apt install -y apache2
sudo a2enmod ssl
sudo a2ensite default-ssl
sudo mkdir /etc/apache2/ssl
sudo cp myCA.key /etc/apache2/ssl/
sudo cp myCA.pem /etc/apache2/ssl/

#Configuring Apache 
sudo rm /etc/apache2/sites-available/default-ssl.conf
sudo nano /etc/apache2/sites-available/default-ssl.conf

<IfModule mod_ssl.c>
<VirtualHost _default_:443>
    ServerName your.host.name
    ServerAdmin webmaster@localhost
    DocumentRoot /var/www/html

    SSLEngine on

    # Your server cert + key:
    SSLCertificateFile      /etc/apache2/ssl/myCA.pem
    SSLCertificateKeyFile   /etc/apache2/ssl/myCA.key

    # If you have an intermediate/chain, add it:
    
    # (On newer Apache, you can also just append the chain to site.crt)

    # Reasonable TLS settings:
    SSLProtocol             all -SSLv3 -TLSv1 -TLSv1.1
    SSLHonorCipherOrder     on
    SSLCipherSuite          HIGH:!aNULL:!MD5:!RC4

    # Optional: redirect HTTP → HTTPS in your :80 vhost (000-default.conf)
    # or here with:
    # <IfModule mod_rewrite.c>
    #   RewriteEngine On
    #   RewriteCond %{HTTPS} !=on
    #   RewriteRule ^ https://%{HTTP_HOST}%{REQUEST_URI} [R=301,L]
    # </IfModule>

    ErrorLog ${APACHE_LOG_DIR}/error.log
    CustomLog ${APACHE_LOG_DIR}/access.log combined
</VirtualHost>
</IfModule>

#Restarting Apache
sudo systemctl restart apache2



