# Hosting a Web App on AWS EC2 (Ubuntu/Linux)

> A step-by-step project to host a simple web application on AWS EC2 using Apache, automated with a user data script, and accessed securely via PuTTY.

---

## Overview
This project demonstrates how to launch an EC2 instance on AWS, configure it with **Apache Web Server** using a **User Data script**, and host a simple webpage. The project also covers how to connect securely to EC2 using **PuTTY**.

---

## Tools & Technologies
- **AWS EC2** (Free Tier, Ubuntu/Amazon Linux AMI)
- **Apache Web Server**
- **PuTTY & PuTTYgen** (for SSH access)
- **Key Pairs** (PEM/PPK)

---

## Steps Performed

### 1. Launch EC2 Instance
1. Login to **AWS Management Console** → EC2 → Launch Instance.
2. Select **Ubuntu** (or Amazon Linux) as AMI.
3. Choose instance type: **t2.micro** (Free Tier eligible).
4. Create or select an existing **Key Pair** (.pem file).
5. **Network Settings**:
   - VPC: **Default VPC**
   - Subnet: **Default subnet**
   - Auto-assign Public IP: **Enabled**
   - Security Group: **Default security group**, then add:
     - **Port 22 (SSH)** → for secure login
     - **Port 80 (HTTP)** → for web hosting
6. In **Advanced Details → User Data**, paste the script:  
   See [ec2_userdata.sh](./ec2_userdata.sh)

---

### 2. Connect to EC2 Using PuTTY
1. Download PuTTY & PuTTYgen → [https://www.putty.org/](https://www.putty.org/)
2. Open **PuTTYgen**:
   - Load your downloaded `.pem` key.
   - Save as `.ppk`.
3. Open **PuTTY**:
   - In *Host Name (or IP)* → enter EC2 **Public IP**.
   - Go to *Connection → SSH → Auth* → Browse your `.ppk` file.
   - Click **Open**.
4. Login with default username:
   - `ubuntu` (if Ubuntu AMI)  
   - `ec2-user` (if Amazon Linux)

---

### 3. Hosting the Web App
- If you added the **User Data script**, Apache is installed and running automatically.  
- The script also creates a default page at `/var/www/html/index.html`.  
- Visit in browser:

      http:// { EC2-PUBLIC-IP }

You should see:  " Hello, EC2 Web Server is running on Free Tier! "


---

### 4. (Alternative) Install Apache Manually
If you did not use the User Data script, after logging in via terminal, run:

For **Ubuntu**:
```bash
sudo apt update -y
sudo apt install apache2 -y
sudo systemctl start apache2
sudo systemctl enable apache2
echo "Hello, Apache is running on my EC2 instance!" | sudo tee /var/www/html/index.html


For Amazon Linux:

    sudo yum update -y
    sudo yum install -y httpd
    sudo systemctl start httpd
    sudo systemctl enable httpd
    echo "Hello, Apache is running on my EC2 instance!" | sudo tee /var/www/html/index.html
