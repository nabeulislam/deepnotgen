# deepnotgen - Worker Setup

A Python-based worker process that requires Node.js and Flutter for the deepnotgen service.

## Prerequisites

- Python 3.6+
- Git
- Internet connection (for downloading Node.js and Flutter)

## Quick Start

### Automated Installation (Recommended)

Make the installer executable and run it:

```bash
chmod +x install.sh
./install.sh
```

The installer will automatically:
- Detect your OS (Linux, macOS, or Windows)
- Install Node.js and npm
- Install Flutter SDK
- Install Python dependencies (websockets)
- Verify all installations

### Manual Installation

If you prefer to install dependencies manually:

#### 1. Install Node.js

**Linux (Ubuntu/Debian):**
```bash
sudo apt-get update
sudo apt-get install -y nodejs npm
```

**Linux (Fedora/RHEL):**
```bash
sudo yum install -y nodejs npm
```

**macOS:**
```bash
brew install node
```

**Windows:**
Download from https://nodejs.org/

#### 2. Install Flutter

**Linux & macOS:**
```bash
git clone https://github.com/flutter/flutter.git ~/flutter
export PATH="$PATH:$HOME/flutter/bin"
flutter --version  # Verify installation
```

Add to your shell configuration file (~/.bashrc or ~/.zshrc):
```bash
export PATH="$PATH:$HOME/flutter/bin"
```

**Windows:**
Download from https://flutter.dev/docs/get-started/install/windows

#### 3. Install Python Dependencies

```bash
python3 -m pip install --user websockets
```

## Running the Worker

Once all dependencies are installed:

```bash
python3 worker.py
```

### Common Options

```bash
python3 worker.py --help          # Show all available options
python3 worker.py --workspace <path>  # Specify custom workspace
python3 worker.py --server-url <url>  # Connect to custom server
```

## Verification

To verify everything is installed correctly:

```bash
node --version      # Should show Node.js version
npm --version       # Should show npm version
flutter --version   # Should show Flutter version
python3 --version   # Should show Python version
python3 -c "import websockets; print('websockets OK')"
```

## Troubleshooting

### Node.js not found after installation

Try updating your PATH:
```bash
source ~/.bashrc  # or ~/.zshrc
```

### Flutter not found after installation

The Flutter binary should be at `~/flutter/bin/flutter`. Add to your PATH:
```bash
export PATH="$HOME/flutter/bin:$PATH"
```

### Permission denied when running install.sh

```bash
chmod +x install.sh
```

### Python websockets import error

```bash
python3 -m pip install --user websockets
```

## Supported Platforms

- ✅ Linux (Ubuntu, Debian, Fedora, RHEL, Arch, etc.)
- ✅ macOS (Intel and Apple Silicon)
- ⚠️ Windows (manual installation required)

## Environment Variables

The worker supports the following environment variables:

- `CRAFTLY_WORKER_USER` - Set a custom worker user identifier
- `USER` or `USERNAME` - Used for worker identification if CRAFTLY_WORKER_USER not set

## License

See LICENSE file for details.

## Support

For issues or questions, please check the main project documentation or contact support.
