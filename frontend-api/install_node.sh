#!/bin/bash
sudo apt update
sudo apt install make
curl -fsSL https://deb.nodesource.com/setup_16.x | sudo -E bash -
sudo apt install -y nodejs git
node -v && npm -v
