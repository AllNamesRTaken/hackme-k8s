#!/bin/bash

# GitHub Setup Script
echo "Setting up GitHub repository..."

# Repository details
GITHUB_USER="AllNamesRTaken"
REPO_NAME="hackme-k8s"

echo "Repository will be created as: https://github.com/${GITHUB_USER}/${REPO_NAME}"
echo ""
echo "To complete the setup:"
echo "1. Go to https://github.com/new"
echo "2. Create a new repository named: ${REPO_NAME}"
echo "3. Make it public"
echo "4. Don't initialize with README (we already have one)"
echo "5. After creating the repo, run the following commands:"
echo ""
echo "git remote add origin https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
echo "git branch -M main"
echo "git push -u origin main"
echo ""
echo "Or if you prefer SSH:"
echo "git remote add origin git@github.com:${GITHUB_USER}/${REPO_NAME}.git"
echo "git branch -M main" 
echo "git push -u origin main"