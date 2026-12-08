
# System Architecture

## 1. Overview

The surveillance robot consists of five major subsystems:

1. Processing and control system
2. Mobility and motor control system
3. Wireless communication system
4. Camera and video monitoring system
5. Environmental sensing system

## 2. Processing and Control

The project evolved through different processing platforms.

- Initial stage: Arduino.
- Intermediate stage: STM32 microcontroller.
- Final stage: Raspberry Pi Zero W.

The final platform was selected to support more advanced processing, peripheral integration, camera monitoring, and environmental sensing.

## 3. Mobility System

The robot uses four 300 RPM DC motors for movement.

Two BTS7960 motor driver modules are used to control the motors. A track-belt mechanism improves traction and stability on uneven surfaces.

## 4. Communication System

Different wireless communication technologies were explored during development:

- HC-05 Bluetooth: Short-range control.
- Ra-02 LoRa: Long-range communication exploration.
- Wi-Fi: Wireless video transmission and monitoring.

Each technology has different range, bandwidth, and power requirements.

## 5. Camera System

The ESP32-CAM module was integrated during the intermediate development stage for video monitoring.

The final report describes the Raspberry Pi Zero W-based platform as supporting improved video streaming and processing.

## 6. Environmental Sensing

The VL53L0X Time-of-Flight sensor was used for distance measurement.

The sensor was mounted on servo motors to enable rotational scanning of the surroundings.

The project explored:
- Distance measurement.
- 2D environmental mapping.
- Basic 3D mapping.

An ultrasonic sensor was also used as an alternative during testing.

## 7. Additional Sensing

A metal detector module with a copper coil was integrated to identify nearby metallic objects.

## 8. Power System

The project progressed from an initial two-cell LiPo arrangement to an 11.1V, 3300mAh LiPo battery during the intermediate stage, followed by a 12V battery system in the final implementation.

A DC-DC converter is included in the final component list for power distribution.

## 9. Overall System Flow

Remote Operator
       |
Wireless Communication
       |
Processing and Control Unit
       |
       |---- Motor Drivers ---- DC Motors ---- Track Belts
       |
       |---- Camera System ---- Video Monitoring
       |
       |---- Distance Sensor ---- Environmental Mapping
       |
       |---- Metal Detector ---- Metallic Object Detection
