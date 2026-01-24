#include "owl_driver.h"
#include <stdio.h>
#include <string.h>

/*
 * NOTE ON WINDOWS COMPATIBILITY:
 *
 * This implementation relies on libpcap for Linux/macOS.
 * For Windows, you must use Npcap (formerly WinPcap) in "WinPcap API-compatible" mode.
 *
 * Files likely requiring modification for Windows porting:
 * - This file (owl_driver.c): Network interface listing and packet injection.
 * - Any raw socket handling code.
 *
 * Windows Headers:
 * #include <pcap.h> (Provided by Npcap SDK)
 *
 * Linux Headers:
 * #include <pcap/pcap.h>
 */

// Dummy global state
static int initialized = 0;
static char current_interface[64];

int awdl_init(const char* interface_name) {
    if (interface_name == NULL) return -1;
    strncpy(current_interface, interface_name, sizeof(current_interface) - 1);
    current_interface[sizeof(current_interface) - 1] = '\0';

    printf("[CORE_DRIVER] Initializing AWDL on interface: %s\n", current_interface);
    // In real implementation: pcap_open_live(...)

    initialized = 1;
    return 0;
}

int awdl_tx(const uint8_t* frame_data, size_t length) {
    if (!initialized) {
        fprintf(stderr, "[CORE_DRIVER] Error: Driver not initialized.\n");
        return -1;
    }

    // In real implementation: pcap_sendpacket(...)
    (void)length;     // Suppress unused parameter warning
    (void)frame_data; // Suppress unused parameter warning

    return 0;
}

void awdl_close() {
    if (initialized) {
        printf("[CORE_DRIVER] Closing AWDL driver.\n");
        initialized = 0;
    }
}
