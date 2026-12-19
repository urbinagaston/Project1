terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_container" "dev_solutions_nginx" {
  name    = "dev_solutions_nginx"
  image   = "134148934511.dkr.ecr.us-east-1.amazonaws.com/hr/nginx:latest"
  restart = "unless-stopped"

  ports {
    internal = 80
    external = 80
  }

  ports {
    internal = 443
    external = 443
  }

  volumes {
    host_path      = "/opt/www"
    container_path = "/usr/share/nginx/html"
  }

  healthcheck {
    test     = ["CMD-SHELL", "wget -O /dev/null http://localhost || exit 1"]
    interval = "5s"
  }
}
