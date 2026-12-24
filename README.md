# Auto-deploy a website to AWS EC2

A push to GitHub builds a Docker image and deploys the website (Nginx) to an EC2 server.
Logs are backed up to S3 and a CloudWatch alarm watches CPU.

Flow: git push -> GitHub Actions -> SSH -> EC2 -> docker build and run -> Nginx serves port 80
