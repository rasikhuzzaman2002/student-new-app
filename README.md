# 🌐 Highly Available Dynamic Web Application with Centralized Logging on AWS

## 📌 Project Overview
This project demonstrates the deployment of a **highly available, fault-tolerant Java 17 / Apache Tomcat 10 Web Application** (`stud-reg-war-0.0.1-SNAPSHOT.war`) across multiple AWS Availability Zones. It features automated infrastructure provisioning via **EC2 User Data**, horizontal scaling with **Auto Scaling Groups (ASG)**, traffic distribution via an **Application Load Balancer (ALB)**, custom domain routing with **Route 53**, and **centralized log & metric monitoring** using the **AWS CloudWatch Agent** and `collectd`.

---

## 🏗️ Architecture & Traffic Flow
```text
End Users (Custom Domain)
       │
       ▼
Amazon Route 53 Hosted Zone (A Alias Record)
       │
       ▼
Application Load Balancer (ALB) [ALB-SG: HTTP/HTTPS]
       │
       ▼ (Target Group Health Checks on Port 8080)
EC2 Auto Scaling Group (Multi-AZ | Ubuntu Server 24.04 LTS) [AppServer-SG]
  ├── Bootstrapped via EC2 User Data Shell Script (Java 17, Maven, Tomcat 10, Git/GitHub)
  ├── Application: Spring Boot .war deployed on Apache Tomcat 10
  └── Monitoring & Alerts: CloudWatch Agent + collectd (30-Day Log Retention) + Amazon SNS Alerts
```

---

## 🛠️ Tech Stack & Tools
* **Cloud & Networking:** AWS EC2, VPC, Application Load Balancer (ALB), Auto Scaling Group (ASG), Route 53, IAM, Amazon SNS
* **Operating System & Runtime:** Ubuntu Server 24.04 LTS, Java 17 (OpenJDK), Apache Tomcat 10, Apache Maven
* **Automation & Version Control:** Git, GitHub, Shell Scripting (EC2 User Data)
* **Monitoring & Logging:** AWS CloudWatch Agent, CloudWatch Logs (30-day retention), `collectd`

---

## ✨ Key Implementation Highlights
1. **Security & Least-Privilege Access Control:** Hardened infrastructure access using custom least-privilege IAM roles (for CloudWatch & SNS permissions) and layered Security Groups (`ALB-SG` and `AppServer-SG`) across multiple Availability Zones.
2. **Automated Bootstrap & GitHub Deployment:** Authored EC2 User Data shell scripts to automate system updates, Java 17 and Apache Tomcat 10 installation, `collectd` setup, and application code cloning/deployment from GitHub.
3. **High Availability & Auto Scaling:** Provisioned an Application Load Balancer (ALB) and Target Groups with automated health checks, paired with a CPU target-tracking EC2 Auto Scaling Group (ASG) and Amazon SNS alerts for horizontal scaling.
4. **Centralized Logging & Retention:** Configured the AWS CloudWatch Unified Agent (integrated with `collectd`) to stream Tomcat application logs, access logs, and OS system metrics to CloudWatch with 30-day retention policies.
5. **Custom Domain Routing:** Configured an Amazon Route 53 Hosted Zone and mapped a custom domain to the Application Load Balancer (ALB) using an `A (Alias)` record.

---

## 📂 Repository Structure
```text
├── src/                    # Java web application source code
├── pom.xml                 # Apache Maven build configuration (.war packaging)
├── scripts/
│   ├── user-data.sh        # EC2 bootstrap script (Java 17, Tomcat 10, Git deployment)
│   └── cloudwatch-config.json # CloudWatch Agent & collectd configuration
└── README.md               # Project documentation
```

---

## 👤 Author
**Rasikhuz Zaman**  
* **LinkedIn:** https://linkedin.com  
* **GitHub:** https://github.com
