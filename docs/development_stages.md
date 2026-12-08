
# Project Development Stages

## Stage 1 – Initial Implementation

The first prototype was developed using Arduino as the primary controller.

### Components
- Arduino board
- HC-05 Bluetooth module
- L298N motor driver
- DC motors
- Two 3.7V LiPo batteries

### Implementation
The initial prototype focused on basic motor movement and short-range Bluetooth control.

## Stage 2 – Intermediate Upgradation

The system was upgraded to improve processing, motor driving capability, communication range, and video monitoring.

### Components
- STM32 microcontroller
- Ra-02 LoRa module
- BTS7960 motor driver
- ESP32-CAM
- Pan-tilt servo mechanism
- 11.1V, 3300mAh LiPo battery

### Improvements
- Improved embedded control.
- Long-range communication exploration.
- Higher-current motor driving.
- Camera-based remote monitoring.
- Two-axis camera positioning.

## Stage 3 – Final Implementation

The final stage focused on advanced processing and environmental sensing.

### Components
- Raspberry Pi Zero W
- VL53L0X ToF sensor
- Servo motors
- Dual BTS7960 motor drivers
- Track-belt mechanism
- Ply-board chassis
- Foam-board enclosure
- 12V power system
- Metal detector module

### Improvements
- Environmental distance scanning.
- 2D mapping and basic 3D mapping exploration.
- Improved mechanical structure.
- Better traction over uneven terrain.
- Additional metallic-object detection.

## Development Summary

The project evolved from a basic remotely controlled robot into a mobile surveillance platform combining video monitoring, environmental sensing, and improved mobility.
