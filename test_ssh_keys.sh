#!/bin/bash

# Test script for SSH Keys functionality in MCP DigitalOcean
# This script demonstrates the new SSH keys and additional parameter support

set -e

echo "=== MCP DigitalOcean SSH Keys Test ==="
echo

# Test environment variable handling
echo "Testing getDefaultSSHKeys() function with environment variables:"

# Test 1: Empty environment variable
unset DIGITALOCEAN_DEFAULT_SSH_KEYS
cd /Users/dgoo2308/git/mcp-digitalocean
go test ./internal/droplet -run TestGetDefaultSSHKeys/Empty_environment_variable -v
echo "✓ Empty environment variable test passed"

# Test 2: Single SSH key
export DIGITALOCEAN_DEFAULT_SSH_KEYS="12345"
go test ./internal/droplet -run TestGetDefaultSSHKeys/Single_SSH_key -v
echo "✓ Single SSH key test passed"

# Test 3: Multiple SSH keys
export DIGITALOCEAN_DEFAULT_SSH_KEYS="12345,67890,11111"
go test ./internal/droplet -run TestGetDefaultSSHKeys/Multiple_SSH_keys -v
echo "✓ Multiple SSH keys test passed"

# Test 4: SSH keys with spaces and invalid values
export DIGITALOCEAN_DEFAULT_SSH_KEYS="  12345  , invalid, 67890 ,   "
go test ./internal/droplet -run TestGetDefaultSSHKeys/SSH_keys_with_invalid_values -v
echo "✓ SSH keys with spaces and invalid values test passed"

echo

# Test convertSSHKeyIDs function
echo "Testing convertSSHKeyIDs() function:"
go test ./internal/droplet -run TestConvertSSHKeyIDs -v
echo "✓ SSH key ID conversion tests passed"

echo

# Test droplet creation with various SSH key scenarios
echo "Testing droplet creation with SSH keys:"
go test ./internal/droplet -run TestDropletTool_createDroplet -v
echo "✓ Droplet creation tests passed"

echo

# Clean up environment
unset DIGITALOCEAN_DEFAULT_SSH_KEYS

echo "=== All SSH Keys Tests Passed! ==="
echo
echo "The MCP DigitalOcean server now supports:"
echo "  • SSH key parameters for droplet creation"
echo "  • Environment variable fallback (DIGITALOCEAN_DEFAULT_SSH_KEYS)"
echo "  • Private networking, IPv6, Tags, and VPC UUID parameters"
echo "  • Full backwards compatibility"
echo
echo "Example usage:"
echo "  export DIGITALOCEAN_DEFAULT_SSH_KEYS=\"12345,67890\""
echo "  # Now all droplets created without explicit SshKeys will use these defaults"
echo
