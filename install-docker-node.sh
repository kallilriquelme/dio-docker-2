#!/bin/bash

echo "Installing Docker on Worker Node..."

# Update packages
apt-get update

# Install dependencies
apt-get install -y apt-transport-https ca-certificates curl software-properties-common

# Add Docker GPG key
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | apt-key add -

# Add Docker repository
add-apt-repository "deb [arch=amd64] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable"

# Install Docker
apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io

# Add vagrant user to docker group
usermod -aG docker vagrant

# Enable and start Docker
systemctl enable docker
systemctl start docker

echo "Waiting for master node to be ready..."
sleep 10

# Check if token file exists and join swarm
if [ -f /vagrant/worker-token.txt ]; then
    TOKEN=$(cat /vagrant/worker-token.txt)
    echo "Joining Docker Swarm..."
    docker swarm join --token $TOKEN 10.10.10.100:2377
    echo "Worker node joined the swarm successfully!"
else
    echo "Warning: Token file not found. Please join manually later."
fi
