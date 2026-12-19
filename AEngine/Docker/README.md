# Docker: Deployment Volume and Working Directory Setting

Build a deployment target Docker image named `content` that declares a persistent volume and sets the working directory inside it, then validate the result using the provided `solve` runner and self-checks.

## Requirements

- Complete `/home/ubuntu/question/Dockerfile` so that it:
  - Starts from `134148934511.dkr.ecr.us-east-1.amazonaws.com/hr/nginx:1.27`
  - Declares the volume `/var/www/html` (`VOLUME`)
  - Sets the working directory to `/var/www/html` (`WORKDIR`)
- Run `solve` in `/home/ubuntu/question` with the prepared commands to:
  - Build the `content` image from the working copy
  - Print the volumes of the `content` image
  - Print the working directory of the `content` image

## Solution

Update `/home/ubuntu/question/Dockerfile`:

```dockerfile
FROM [134148934511.dkr.ecr.us-east-1.amazonaws.com/hr/nginx:1.27](https://134148934511.dkr.ecr.us-east-1.amazonaws.com/hr/nginx:1.27)

VOLUME /var/www/html
WORKDIR /var/www/html
