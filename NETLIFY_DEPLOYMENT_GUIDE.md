# Netlify Deployment Guide for 1Dev AI Site

This guide explains how to deploy your Next.js 15 site to Netlify.

## Prerequisites

- A Netlify account (sign up at https://app.netlify.com)
- Git installed locally
- The project is already built successfully

## Deployment Options

### Option 1: Deploy via Git (Recommended)

This is the recommended approach as it enables automatic deployments on every push.

#### Steps:

1. **Push to GitHub/GitLab/Bitbucket:**
   ```bash
   # If not already done, create a new repository on your Git provider
   git remote add origin <your-repo-url>
   git push -u origin master
   ```

2. **Connect to Netlify:**
   - Go to https://app.netlify.com
   - Click "Add new site" > "Import an existing project"
   - Choose your Git provider and authorize Netlify
   - Select your repository
   - Netlify will auto-detect Next.js settings:
     - Build command: `bun run build` (or `npm run build`)
     - Publish directory: `.next`
     - The build plugin `@netlify/plugin-nextjs` will be automatically used
   - Click "Deploy site"

3. **Your site will be live in a few minutes!**

### Option 2: Deploy via Netlify CLI

Use this if you prefer command-line deployment or want to test before committing to Git.

#### Steps:

1. **Get your Netlify Auth Token:**
   - Go to https://app.netlify.com/user/applications
   - Under "Personal access tokens", click "New access token"
   - Give it a name and copy the token

2. **Set the environment variable:**
   ```bash
   export NETLIFY_AUTH_TOKEN=your_token_here
   ```

3. **Run the deployment script:**
   ```bash
   ./deploy-to-netlify.sh
   ```
   
   Or manually:
   ```bash
   bunx netlify deploy --prod --auth "$NETLIFY_AUTH_TOKEN"
   ```

### Option 3: Deploy via Netlify Drop (Manual Upload)

For quick one-time deployments:

1. Build your project:
   ```bash
   bun run build
   ```

2. Go to https://app.netlify.com/drop
3. Drag and drop the `.next` folder

**Note:** This method has limitations with Next.js dynamic features.

## Configuration

### netlify.toml

The project is already configured with `netlify.toml`:

```toml
[images]
  remote_images = ["https://source.unsplash.com/.*", "https://images.unsplash.com/.*", "https://ext.same-assets.com/.*", "https://ugc.same-assets.com/.*"]

[build]
  command = "bun run build"
  publish = ".next"

[[plugins]]
  package = "@netlify/plugin-nextjs"
```

This configuration:
- ✅ Sets up the build command using Bun
- ✅ Specifies the publish directory as `.next`
- ✅ Uses the `@netlify/plugin-nextjs` plugin for Next.js 15 support
- ✅ Allows remote images from Unsplash and Same Assets

### next.config.js

The Next.js configuration is set up for dynamic deployment:
- Image optimization is enabled
- Remote image domains are configured
- TypeScript and ESLint checks are enabled during build

## Environment Variables

If your site needs environment variables:

1. **Via Netlify Dashboard:**
   - Go to Site settings > Environment variables
   - Add your variables

2. **Via CLI:**
   ```bash
   bunx netlify env:set VARIABLE_NAME "value"
   ```

## Post-Deployment

After deployment:

1. **Custom Domain:**
   - Go to Site settings > Domain management
   - Add your custom domain

2. **Enable Skew Protection (Optional):**
   For better handling of deployments while users are active:
   - Add environment variable: `NETLIFY_NEXT_SKEW_PROTECTION=true`
   - Redeploy

3. **Monitor Deployment:**
   - Check the deploy log for any warnings or errors
   - Test all routes and functionality

## Troubleshooting

### Build Fails

- Check the deploy log in Netlify dashboard
- Ensure all dependencies are in `package.json`
- Run `bun run build` locally to catch errors

### 404 Errors on Routes

- Verify `netlify.toml` has correct publish directory
- Ensure `@netlify/plugin-nextjs` plugin is installed
- Check that routes are properly defined in Next.js

### Image Optimization Issues

- Verify remote image domains in both `netlify.toml` and `next.config.js`
- Check Netlify Image CDN documentation

## Resources

- [Netlify Next.js Documentation](https://docs.netlify.com/build/frameworks/framework-setup-guides/nextjs/overview/)
- [Next.js on Netlify Support](https://answers.netlify.com/)
- [OpenNext Adapter (used by Netlify)](https://github.com/opennextjs/opennextjs-netlify)

## Quick Start

**Fastest way to deploy:**

```bash
# 1. Push to GitHub
git remote add origin <your-repo-url>
git push -u origin master

# 2. Go to https://app.netlify.com
# 3. Click "Add new site" > "Import an existing project"
# 4. Select your repository
# 5. Click "Deploy site"
```

Your site will be live at `https://your-site-name.netlify.app`!
