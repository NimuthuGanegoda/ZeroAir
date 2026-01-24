cmake_minimum_required(VERSION 3.10)
project(aether_driver C)

set(CMAKE_C_STANDARD 11)

include_directories(include)

# Create a shared library
add_library(aether_driver SHARED src/owl_driver.c)

# If we were linking against pcap:
# find_package(PCAP REQUIRED)
# target_link_libraries(aether_driver ${PCAP_LIBRARIES})

# For now, just the stub
