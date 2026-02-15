# GitLab Runner Automation – Dockerized Workout App CI Pipeline

## 📌 Project Overview

This project demonstrates a real-world DevOps workflow using:

- Dockerized Flask workout application  
- Nginx reverse proxy  
- GitLab CI/CD  
- Self-hosted GitLab Runner on AWS EC2  
- Infrastructure provisioning with Terraform  
- Configuration management with Ansible  

The goal is to simulate a production-like CI/CD pipeline where code is automatically built and deployed using a self-managed runner.

---

## 🧱 Tech Stack

- Python (Flask)  
- Docker  
- Nginx  
- GitLab CI/CD  
- GitLab Runner (Self-hosted)  
- AWS EC2 (Ubuntu)  
- Terraform  
- Ansible  
- Git & GitHub  

---

## 🏗 Architecture

### CI/CD Flow

Developer Push → GitLab Repo → GitLab CI Pipeline → Self-Hosted Runner (EC2) → Docker Build & Deploy

### Application Flow

Client Browser → Nginx (Port 80) → Flask App (Port 8000) → Docker Container

---

## 📁 Project Structure

gitlab-runner-lab/

- app/  
  - app.py  
  - requirements.txt  
  - templates/  
  - Dockerfile  

- nginx/  
  - default.conf  
  - Dockerfile  

- terraform/  
  - main.tf  

- ansible/  
  - inventory.ini  
  - install_runner.yml  

- .gitlab-ci.yml  
- .gitignore  
- README.md  

---

## 🚀 CI/CD Workflow

1. Developer pushes code to GitLab  
2. GitLab triggers CI pipeline  
3. Self-hosted EC2 runner picks the job  
4. Docker image is built  
5. Container is deployed automatically  
6. App becomes accessible via EC2 public IP  

---

## 🐳 Auto-Restart Deployment

Containers run with:

--restart unless-stopped

This ensures:

- Container survives EC2 reboot  
- No manual redeploy needed  
- Production-like reliability  

---

## 🌐 Access the Application

http://<EC2_PUBLIC_IP>

---

## 🔐 Security Practices

- .gitignore excludes secrets and state files  
- Terraform state not committed  
- SSH keys excluded  
- Runner tokens protected  

---

## 🎯 Learning Outcomes

- GitLab CI/CD pipeline creation  
- Self-hosted runner setup  
- Docker containerization  
- Nginx reverse proxy setup  
- Infrastructure as Code  
- Configuration automation  
- Cloud deployment on AWS  

---

## 📈 Future Improvements

- Push images to DockerHub/ECR  
- Add automated testing stage  
- Monitoring & logging  
- Multi-stage Docker builds  
- Kubernetes deployment  

---

## 🏁 Conclusion

This project simulates a real DevOps workflow where infrastructure, configuration, and CI/CD pipelines automate application delivery.

It demonstrates hands-on skills in:

- Automation  
- Cloud  
- Containers  
- CI/CD  
- Infrastructure as Code  

---

## 👤 Author

Fazil Ahmed  
Aspiring DevOps Engineer
