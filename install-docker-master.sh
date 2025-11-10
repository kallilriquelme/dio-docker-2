#!/bin/bash

echo "Installing Docker on Master Node..."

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

echo "Initializing Docker Swarm..."

# Initialize Docker Swarm
docker swarm init --advertise-addr 10.10.10.100

# Save join token to shared folder
docker swarm join-token worker -q > /vagrant/worker-token.txt

echo "Master node setup complete!"
echo "Worker join token saved to /vagrant/worker-token.txt"
