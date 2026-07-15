# AWS ECS Fargate Static Web App

A two-page static web app deployed on AWS ECS Fargate with an Application Load Balancer, built entirely with Terraform raw resources.

## Live URLs
- http://ecs-demo-alb-1465116821.us-east-1.elb.amazonaws.com/page1
- http://ecs-demo-alb-1465116821.us-east-1.elb.amazonaws.com/page2

## Project Structure
- app/ — Dockerfile, Nginx config, page1.html, page2.html
- terraform/ — All infrastructure as code

## How to Deploy
1. aws configure
2. Create ECR repo and push Docker image
3. cd terraform && terraform init && terraform apply
4. Open page1_url and page2_url from Terraform outputs

## Architecture
Internet -> ALB -> ECS Fargate Tasks (private subnets) <- ECR image

## Route 53
Not configured due to sandbox limitations. Would use an alias A record pointing app.yourdomain.com to the ALB DNS name.
