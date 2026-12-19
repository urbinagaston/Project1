# Terraform: Launching a Docker Container with Health Check

Dev Solutions Inc., a leading software development company, is in the process of establishing a local development environment using Docker containers. To ensure consistency and efficiency, the DevOps team uses Terraform to automate the provisioning of the containers. Their current task is to deploy a Docker container running NGINX to facilitate their development and testing activities.

## Requirements

Complete the file stub `/home/ubuntu/1840499-terraform-launching-docker-container-with-health-check/main.tf` to fulfill the following requirements:

- Launch a Docker container using the latest `134148934511.dkr.ecr.us-east-1.amazonaws.com/hr/nginx:latest` image from Docker Hub.
- Name the container `dev_solutions_nginx`.
- Map port `80` on the host to port `80` on the container.
- Map port `443` on the host to port `443` on the container.
- Mount the host directory `/opt/www` to the container directory `/usr/share/nginx/html` for serving HTML documents.
- Make sure the container policy declares restart until it is stopped.
- Implement a health check for the container that executes `wget -O /dev/null http://localhost || exit 1` every 5 seconds.

## Notes

- The completed solution will be evaluated in a new, clean environment. Any changes made manually will be lost. Only changes to the `main.tf` file in `/home/ubuntu/1840499-terraform-launching-docker-container-with-health-check` will be carried to the new environment.
- Run `sudo solve` in the same directory as the `main.tf` as a shortcut to execute the code and check for runtime errors. Judge the accuracy of the results manually.
```[cite: 1]
