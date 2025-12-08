# Environment Variables Setup

This project uses environment variables for configuration. Follow these steps to set up:

## Setup Instructions

1. **Copy the template file:**
   ```bash
   cp env.template .env
   ```

2. **Edit `.env` file:**
   Open `.env` and update the values with your actual configuration:
   ```
   BASE_URL=https://sacron-backend.devstagearea.com
   API_URL=https://sacron-backend.devstagearea.com/api
   THIRD_PARTY_BASE_URL=http://www.cloudinverter.net/dist/server/api/CodeIgniter/index.php
   THIRD_PARTY_BASE_URL2=https://eu.uzenergy-portal.com
   GOOGLE_MAP_KEY=AIzaSyB8HAul4vIiKkXgT7D_7WizIJTU0oWsCF8
   ```

3. **For Web builds:**
   - Make sure `.env` file is in the root directory
   - The app will automatically load it on startup

4. **Important:**
   - Never commit `.env` file to git (it's in `.gitignore`)
   - Always use `env.template` as a reference
   - If `.env` is missing, the app will use default values from `app_constants.dart`

## Environment Variables

- `BASE_URL`: Base URL for the backend API
- `API_URL`: Full API endpoint URL
- `THIRD_PARTY_BASE_URL`: First third-party service URL
- `THIRD_PARTY_BASE_URL2`: Second third-party service URL
- `GOOGLE_MAP_KEY`: Google Maps API key

## Troubleshooting

If the app doesn't load environment variables:
1. Check that `.env` file exists in the root directory
2. Verify the file format (no spaces around `=`)
3. Check console logs for loading errors
4. The app will fallback to default values if `.env` is not found

