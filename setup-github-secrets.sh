#!/bin/bash

# GitHub Secrets Setup Script for AE Safety Platform
# This script configures all required secrets in GitHub

set -e

echo "🔐 AE Safety Platform - GitHub Secrets Configuration"
echo "=================================================="
echo ""

# Check if gh CLI is installed
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI not found. Install it with: brew install gh"
    exit 1
fi

# Check if user is authenticated
if ! gh auth status &> /dev/null; then
    echo "❌ Not authenticated with GitHub. Run: gh auth login"
    exit 1
fi

# Get repository info
REPO=$(gh repo view --json nameWithOwner -q)
echo "📦 Repository: $REPO"
echo ""

# Function to set secret
set_secret() {
    local key=$1
    local value=$2
    echo "Setting secret: $key"
    echo "$value" | gh secret set "$key"
}

# AI Services
echo "🤖 Configuring AI Services..."
read -sp "Enter OpenAI API Key (sk-...): " OPENAI_API_KEY
set_secret "OPENAI_API_KEY" "$OPENAI_API_KEY"

read -sp "Enter Anthropic API Key (sk-ant-...): " ANTHROPIC_API_KEY
set_secret "ANTHROPIC_API_KEY" "$ANTHROPIC_API_KEY"

# Social Media
echo ""
echo "📱 Configuring Social Media..."
read -sp "Enter Twitter API Key: " TWITTER_API_KEY
set_secret "TWITTER_API_KEY" "$TWITTER_API_KEY"

read -sp "Enter Twitter API Secret: " TWITTER_API_SECRET
set_secret "TWITTER_API_SECRET" "$TWITTER_API_SECRET"

read -sp "Enter Twitter Access Token: " TWITTER_ACCESS_TOKEN
set_secret "TWITTER_ACCESS_TOKEN" "$TWITTER_ACCESS_TOKEN"

read -sp "Enter Twitter Access Secret: " TWITTER_ACCESS_SECRET
set_secret "TWITTER_ACCESS_SECRET" "$TWITTER_ACCESS_SECRET"

# Email Services
echo ""
echo "📧 Configuring Email Services..."
read -sp "Enter SendGrid API Key (SG....): " SENDGRID_API_KEY
set_secret "SENDGRID_API_KEY" "$SENDGRID_API_KEY"

read -sp "Enter Resend API Key (re_...): " RESEND_API_KEY
set_secret "RESEND_API_KEY" "$RESEND_API_KEY"

read -sp "Enter Gmail App Password: " GMAIL_PASSWORD
set_secret "GMAIL_PASSWORD" "$GMAIL_PASSWORD"

# Database
echo ""
echo "🗄️  Configuring Database..."
read -sp "Enter PostgreSQL Database URL: " DATABASE_URL
set_secret "DATABASE_URL" "$DATABASE_URL"

# Authentication
echo ""
echo "🔑 Configuring Authentication..."
read -sp "Enter JWT Secret (use: openssl rand -base64 32): " JWT_SECRET
set_secret "JWT_SECRET" "$JWT_SECRET"

read -sp "Enter NextAuth Secret (use: openssl rand -base64 32): " NEXTAUTH_SECRET
set_secret "NEXTAUTH_SECRET" "$NEXTAUTH_SECRET"

# Payment
echo ""
echo "💳 Configuring Payment..."
read -sp "Enter Stripe Secret Key (sk_live_...): " STRIPE_SECRET_KEY
set_secret "STRIPE_SECRET_KEY" "$STRIPE_SECRET_KEY"

read -sp "Enter Stripe Publishable Key (pk_live_...): " STRIPE_PUBLISHABLE_KEY
set_secret "STRIPE_PUBLISHABLE_KEY" "$STRIPE_PUBLISHABLE_KEY"

# Vercel
echo ""
echo "🚀 Configuring Vercel..."
read -sp "Enter Vercel Token: " VERCEL_TOKEN
set_secret "VERCEL_TOKEN" "$VERCEL_TOKEN"

read -sp "Enter Vercel Organization ID: " VERCEL_ORG_ID
set_secret "VERCEL_ORG_ID" "$VERCEL_ORG_ID"

read -sp "Enter Vercel Project ID: " VERCEL_PROJECT_ID
set_secret "VERCEL_PROJECT_ID" "$VERCEL_PROJECT_ID"

# Optional: Slack
echo ""
read -p "Enter Slack Webhook URL (optional, press Enter to skip): " SLACK_WEBHOOK
if [ ! -z "$SLACK_WEBHOOK" ]; then
    set_secret "SLACK_WEBHOOK" "$SLACK_WEBHOOK"
fi

echo ""
echo "✅ All secrets configured successfully!"
echo ""
echo "📝 Secrets configured:"
gh secret list

echo ""
echo "🎉 GitHub is ready for CI/CD deployment!"
echo "Next steps:"
echo "1. Push code to GitHub: git push origin main"
echo "2. GitHub Actions will automatically:"
echo "   - Run tests and linting"
echo "   - Perform security scanning"
echo "   - Deploy to Vercel (production)"
echo ""
