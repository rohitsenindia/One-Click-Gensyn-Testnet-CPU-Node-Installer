#!/bin/bash
set -e

echo "=== Gensyn RL-Swarm CPU Node Auto Installer ==="

# Update system
sudo apt update && sudo apt upgrade -y

# Install dependencies
sudo apt install -y screen curl iptables build-essential git wget lz4 jq make gcc nano automake autoconf tmux htop nvme-cli libgbm1 pkg-config libssl-dev libleveldb-dev tar clang bsdmainutils ncdu unzip python3 python3-pip python3-venv python3-dev

# Install Node.js & Yarn
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo bash -
sudo apt install -y nodejs
npm install -g yarn

# Clone Gensyn RL Swarm
if [ ! -d "rl-swarm" ]; then
  git clone https://github.com/gensyn-ai/rl-swarm.git
fi

cd rl-swarm

# Setup Python environment
python3 -m venv .venv
source .venv/bin/activate

# Run node inside screen
screen -S swarm -dm bash -c "source .venv/bin/activate && ./run_rl_swarm.sh"

echo
echo "✅ Node started successfully!"
echo "To check logs: screen -r swarm"
echo "To exit screen (keep running): Ctrl + A + D"
echo
echo "Dashboard: http://localhost:3000/"
