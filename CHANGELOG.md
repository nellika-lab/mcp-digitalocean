# MCP DigitalOcean Changelog

## [Enhanced] SSH Keys and Additional Parameters Support for Droplet Creation

### Overview
Enhanced the `droplet-create` tool to support SSH keys and additional parameters that are essential for modern cloud infrastructure deployment, particularly for Linux distributions like Rocky Linux that require SSH key authentication.

### New Features Added

#### 1. SSH Keys Support
- **Parameter**: `SshKeys` (array of numbers)
- **Description**: SSH key IDs to add to the droplet
- **Environment Variable Fallback**: `DIGITALOCEAN_DEFAULT_SSH_KEYS`
  - Format: Comma-separated list of SSH key IDs (e.g., "12345,67890,11111")
  - Used automatically when `SshKeys` parameter is not provided
  - Invalid key IDs are silently skipped

#### 2. Private Networking
- **Parameter**: `PrivateNetworking` (boolean, default: false)
- **Description**: Enable private networking for the droplet

#### 3. IPv6 Support
- **Parameter**: `IPv6` (boolean, default: false)
- **Description**: Enable IPv6 for the droplet

#### 4. Tags Support
- **Parameter**: `Tags` (array of strings)
- **Description**: Tags to apply to the droplet for organization and billing

#### 5. VPC Support
- **Parameter**: `VpcUuid` (string, optional)
- **Description**: VPC UUID to attach the droplet to

### Implementation Details

#### Helper Functions
- `getDefaultSSHKeys()`: Reads and parses default SSH keys from environment variable
- `convertSSHKeyIDs([]int)`: Converts integer SSH key IDs to DigitalOcean SDK format

#### Backwards Compatibility
- All existing functionality remains unchanged
- New parameters are optional with sensible defaults
- Environment variable fallback ensures seamless SSH key deployment

### Testing
- Added comprehensive unit tests for new functionality
- Tests cover SSH key handling, environment variable fallback, parameter processing
- All existing tests continue to pass
- Added edge case testing for invalid SSH key IDs and empty environment variables

### Usage Examples

#### Creating a droplet with SSH keys
```json
{
  "Name": "my-droplet",
  "Size": "s-1vcpu-1gb",
  "ImageID": 987654321,
  "Region": "nyc3",
  "SshKeys": [12345, 67890]
}
```

#### Using environment variable for default SSH keys
```bash
export DIGITALOCEAN_DEFAULT_SSH_KEYS="12345,67890"
# SSH keys will be automatically applied to all droplets when SshKeys parameter is omitted
```

#### Full-featured droplet creation
```json
{
  "Name": "production-server",
  "Size": "s-2vcpu-4gb", 
  "ImageID": 987654321,
  "Region": "nyc3",
  "SshKeys": [12345, 67890],
  "PrivateNetworking": true,
  "IPv6": true,
  "Tags": ["production", "web", "backend"],
  "VpcUuid": "vpc-12345678",
  "Backup": true,
  "Monitoring": true
}
```

### Technical Changes

#### Files Modified
- `internal/droplet/droplet_tools.go`: Enhanced `createDroplet` function and tool definition
- `internal/droplet/droplet_tools_test.go`: Added comprehensive test coverage

#### Dependencies
- No new external dependencies added
- Utilizes existing DigitalOcean Go SDK (`godo`) capabilities

### Benefits
1. **Modern Linux Compatibility**: Supports Rocky Linux and other distributions requiring SSH keys
2. **Infrastructure as Code**: Better automation support with environment variable fallback
3. **Complete Feature Parity**: Matches DigitalOcean API capabilities for droplet creation
4. **Operational Excellence**: Tags and VPC support for better resource organization
5. **Security Best Practices**: SSH key authentication instead of password-based access

### Migration Notes
- Existing MCP configurations continue to work without changes
- Optionally set `DIGITALOCEAN_DEFAULT_SSH_KEYS` environment variable for automatic SSH key application
- New parameters can be gradually adopted as needed
