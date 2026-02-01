#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SECRETS_DIR="$SCRIPT_DIR/config/secrets"

echo "Setting up MongoDB security files..."

# Create secrets directory if it doesn't exist
mkdir -p "$SECRETS_DIR"

# Generate keyfile for replica set authentication (756 bytes random)
if [ ! -f "$SECRETS_DIR/keyfile" ]; then
    echo "Generating keyfile..."
    openssl rand -base64 756 > "$SECRETS_DIR/keyfile"
    chmod 400 "$SECRETS_DIR/keyfile"
    echo "  Created: $SECRETS_DIR/keyfile"
else
    echo "  Keyfile already exists, skipping..."
fi

# Generate password file for mongot authentication
if [ ! -f "$SECRETS_DIR/passwordFile" ]; then
    echo "Generating passwordFile..."
    openssl rand -base64 32 > "$SECRETS_DIR/passwordFile"
    chmod 400 "$SECRETS_DIR/passwordFile"
    echo "  Created: $SECRETS_DIR/passwordFile"
else
    echo "  PasswordFile already exists, skipping..."
fi

# Create placeholder API key files for Voyage AI
if [ ! -f "$SECRETS_DIR/voyage-api-query-key" ]; then
    echo "Creating voyage-api-query-key placeholder..."
    echo "YOUR_VOYAGE_QUERY_API_KEY_HERE" > "$SECRETS_DIR/voyage-api-query-key"
    chmod 400 "$SECRETS_DIR/voyage-api-query-key"
    echo "  Created: $SECRETS_DIR/voyage-api-query-key (UPDATE WITH YOUR ACTUAL KEY)"
else
    echo "  voyage-api-query-key already exists, skipping..."
fi

if [ ! -f "$SECRETS_DIR/voyage-api-indexing-key" ]; then
    echo "Creating voyage-api-indexing-key placeholder..."
    echo "YOUR_VOYAGE_INDEXING_API_KEY_HERE" > "$SECRETS_DIR/voyage-api-indexing-key"
    chmod 400 "$SECRETS_DIR/voyage-api-indexing-key"
    echo "  Created: $SECRETS_DIR/voyage-api-indexing-key (UPDATE WITH YOUR ACTUAL KEY)"
else
    echo "  voyage-api-indexing-key already exists, skipping..."
fi

echo ""
echo "Setup complete!"
echo ""
echo "IMPORTANT: Before running docker compose, update the Voyage AI API key files:"
echo "  1. Edit $SECRETS_DIR/voyage-api-query-key"
echo "  2. Edit $SECRETS_DIR/voyage-api-indexing-key"
echo ""
echo "Then run: docker compose up -d"
