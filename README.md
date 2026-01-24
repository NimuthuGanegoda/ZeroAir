# ZeroAir

**ZeroAir** is an open-source initiative to re-engineer Apple's AirDrop protocol for Windows and Linux ecosystems. This project bridges the gap between closed Apple devices and the rest of the world, enabling seamless peer-to-peer file sharing.

## Mission

The goal of Aether is to provide a robust, cross-platform implementation of the Apple Wireless Direct Link (AWDL) and AirDrop protocols. By combining a high-performance C-based core driver with a flexible Python protocol layer, Aether aims to deliver a stable and performant experience on non-Apple hardware.

## Project Structure

The repository is organized into three main components:

*   **`core_driver/`** (C): The low-level network interface and driver. This component handles frame injection, monitor mode, and interaction with the wireless network card. It is based on the [OWL](https://github.com/seemoo-lab/owl) project.
*   **`protocol_layer/`** (Python): The high-level AirDrop protocol implementation. This layer handles TLS handshakes, HTTP servers, mDNS discovery, and file transfer logic. It calls into the `core_driver` for packet transmission. It is based on [OpenDrop](https://github.com/seemoo-lab/opendrop).
*   **`ui_tray/`** (Planned): A system tray application to provide a user-friendly interface for discovering devices and sharing files.

## Windows & Linux Compatibility

Aether is designed to be cross-platform, but there are important differences in the underlying network stack requirements:

### Linux
*   **Requirements**: Standard `libpcap` and a Wi-Fi card capable of Monitor Mode and Frame Injection.
*   **Driver**: Uses `packet_mmap` or standard raw sockets via `libpcap`.

### Windows
*   **Requirements**: **Npcap** (installed in "WinPcap API-compatible Mode") is strictly required. Standard WinPcap is deprecated and may not work.
*   **Driver**: The C core must be compiled against the Npcap SDK.
*   **Porting Note**: Files in `core_driver/src` referencing `<pcap.h>` or `<arpa/inet.h>` will need Windows-specific equivalents (e.g., `Winsock2.h`). The current stub implementation contains notes on where these changes are needed.

## Credits & Acknowledgements

This project is heavily based on the groundbreaking research and open-source code provided by the **Secure Mobile Networking Lab (SEEMOO)** at the Technical University of Darmstadt.

*   **OpenDrop**: [https://github.com/seemoo-lab/opendrop](https://github.com/seemoo-lab/opendrop)
*   **OWL (Open Wireless Link)**: [https://github.com/seemoo-lab/owl](https://github.com/seemoo-lab/owl)

We express our sincere gratitude to the original authors:
*   Milan Stute
*   Alexander Heinrich
*   Matthias Hollick
*   And the entire SEEMOO team.

## Building from Source

### Prerequisites
*   CMake >= 3.10
*   GCC or Clang (Linux), MSVC (Windows)
*   Python 3.8+

### Build Core Driver
```bash
cd core_driver
mkdir build && cd build
cmake ..
make
```

### Run Protocol Layer
```bash
cd protocol_layer
pip install -r requirements.txt
python -m opendrop.driver_bridge
```

## License

Aether is licensed under the **GNU General Public License v3.0**, inheriting the license from the original OpenDrop and OWL projects.
