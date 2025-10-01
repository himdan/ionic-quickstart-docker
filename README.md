#Legacy angular
Docker environment for a **IONIC** application.
## Prerequisites

Make sure you have installed all of the following prerequisites on your development machine: <br>
Check the official Docker documentation for information how to install Docker on your operating system. And then install Docker and supporting tools.

* Docker - [Official Website] - <a href="https://docs.docker.com/engine/install/">docker</a> <br>
* Docker Compose - [Official Website] - <a href="https://docs.docker.com/compose/install/">docker-compose</a> <br>
## Check ionic requirement
Check the ionic requirements in this page
> https://ionicframework.com/docs/intro/environment<br>
## BUILD REQUIRED DOCKER IMAGES
create the nvm_node docker image
```bash
docker build -f .docker/Dockerfile -t ionic_cross_platform  --build-arg
NODE_VERSION=<NODE_VERSION\> .
```
WITH <NODE_VERSION\> is the node version calculated from  package.json
For example the current package.json work with the version 22.2.0 
```bash
docker build -f .docker/Dockerfile -t ionic_cross_platform --build-arg NODE_VERSION=22.2.0  . 
```

to serve the command line service
```bash
docker-compose up -d 
```
## Check the environment
```bash
docker compose exec ionic_cli bash -l