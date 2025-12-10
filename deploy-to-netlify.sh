#!/bin/bash

# Netlify Deployment Script
# This script helps deploy the 1Dev AI Site to Netlify

echo "=== 1Dev AI Site - Netlify Deployment ==="
echo ""

# Check if NETLIFY_AUTH_TOKEN is set
if [ -z "$NETLIFY_AUTH_TOKEN" ]; then
    echo "ERROR: NETLIFY_AUTH_TOKEN environment variable is not set"
    echo ""
    echo "To deploy, you need to:"
    echo "1. Get your Netlify Personal Access Token from: https://app.netlify.com/user/applications"
    echo "2. Set it as an environment variable:"
    echo "   export NETLIFY_AUTH_TOKEN=your_token_here"
    echo "3. Run this script again"
    echo ""
    echo "Alternatively, you can:"
    echo "- Deploy via Git: Push this repo to GitHub and connect it to Netlify"
    echo "- Deploy via Netlify UI: Drag and drop the .next folder"
    exit 1
fi

# Build the project
echo "Building the project..."
bun run build

if [ $? -ne 0 ]; then
    echo "ERROR: Build failed"
    exit 1
fi

echo "Build successful!"
echo ""

# Deploy to Netlify
echo "Deploying to Netlify..."
bunx netlify deploy --prod --auth "$NETLIFY_AUTH_TOKEN"

if [ $? -eq 0 ]; then
    echo ""
    echo "=== Deployment Successful! ==="
else
    echo ""
    echo "=== Deployment Failed ==="
    exit 1
fi
