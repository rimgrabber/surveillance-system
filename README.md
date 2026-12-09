# Surveillance System for Military Applications (Embedded Systems-Based)

This project focuses on developing a remote mobile surveillance platform for military and high-risk environments. It integrates wireless mobility, camera-based monitoring, pan-tilt control, environmental distance sensing, and metal detection to improve remote situational awareness.

The system evolved through multiple development stages, beginning with an Arduino-based Bluetooth-controlled prototype and progressing towards an upgraded platform using Raspberry Pi Zero W, LiDAR-based scanning, and Processing-based 3D visualization.

## 🛠 Components

### Hardware

- Arduino UNO – Initial prototype controller
- Raspberry Pi Zero W – Upgraded processing platform
- STM32 Microcontroller – Intermediate development platform
- ESP32-CAM (AI Thinker) – Camera streaming
- 2x HC-05 Bluetooth Modules – Wireless communication
- Ra-02 LoRa Module – Extended-range communication exploration
- 2x Servo Motors – Pan-tilt and sensor scanning mechanism
- DC Motors – Mobile platform movement
- BTS7960 Motor Drivers – DC motor control
- VL53L0X ToF Sensor – Distance measurement and environmental scanning
- HC-SR04 Ultrasonic Sensor – Alternative distance sensing during testing
- Metal Detector Module – Detection of nearby metallic objects
- LiPo Battery and DC-DC Converter – Power supply and voltage regulation

### Software and Development Tools

- Arduino IDE – Embedded programming
- C# / Visual Studio (.NET WinForms) – Mouse-based control GUI
- Python / C++ – Raspberry Pi-side processing
- Processing IDE – Real-time mapping and visualization
- Processing Sketch (.pde) – 2D mapping and 3D point-cloud rendering

## 📷 Features

- **Real-Time Video Monitoring:** Camera feed through ESP32-CAM.
- **Pan-Tilt Camera Control:** Servo-based camera positioning for directional surveillance.
- **Wireless Mobility:** Remote directional movement using Bluetooth commands (F/B/L/R) in the initial prototype.
- **Mouse-Based Control:** C# GUI for controlling turret movement using mouse input.
- **Extended-Range Communication:** LoRa communication explored for remote control.
- **Distance Measurement:** ToF and ultrasonic sensor-based environmental measurement.
- **2D Environmental Mapping:** Rotational distance scanning and graphical representation of the surrounding environment.
- **3D Point-Cloud Visualization:** Processing-based visualization of scanned distance data using x, y, and z coordinates.
- **Metal Detection:** Integrated metal detection module for identifying nearby metallic objects.

## 🗺️ LiDAR Mapping and 3D Visualization

The mapping subsystem uses a servo-mounted distance sensor to scan the surrounding environment across a grid of angular positions.

The VL53L0X Time-of-Flight (ToF) sensor collects distance measurements while the pan-tilt mechanism sweeps across the scanning area. The Raspberry Pi Zero W handles sensor-data acquisition and transmits the readings to a PC, where a Processing sketch performs visualization and mapping.

### Mapping Workflow

1. **Sensor Scanning:** The pan-tilt mechanism sweeps the distance sensor across selected angular positions.
2. **Distance Acquisition:** The VL53L0X measures the distance at each scanning position.
3. **Coordinate Conversion:** Each distance measurement is converted into x, y, and z coordinates using the corresponding scan angles.
4. **Data Transmission:** The generated coordinate data is streamed to a PC.
5. **Processing Visualization:** The Processing sketch receives the coordinate data and renders a live, height-coloured 3D point cloud.

### Mapping Modes

| Scanning Method | Mapping Output |
|---|---|
| Single-axis angular sweep | 2D environmental map |
| Two-axis angular sweep | Basic 3D point-cloud visualization |

The Processing environment provides a graphical representation of the scanned surroundings, improving spatial awareness through real-time visualization.

**Mapping implementation:** `raspberry_pi/lidar_mapping/`

*Note: The Processing sketch performs PC-side visualization. The Raspberry Pi is responsible for sensor-side acquisition and data transmission.*

## 💻 Code Overview

The repository contains the publicly shareable source files and supporting instructions for the surveillance system. The STM32 and Raspberry Pi source codes are not included in this repository.

| Folder / File | Description |
|---|---|
| `arduino_code/pan_tilt_servo.ino` | Arduino code for controlling the pan-and-tilt servo mechanism. It enables directional movement of the mounted camera or sensor assembly. |
| `bluetooth_control/MouseControl.cs` | C# application code for the Bluetooth-based mouse control interface. It provides a PC-side interface for sending movement commands. |
| `bluetooth_movement/movement_control.ino` | Arduino code for receiving Bluetooth commands and controlling the movement of the robotic platform. |
| `esp32_cam/Instructions.txt` | Setup instructions and configuration guidance for the ESP32-CAM module used for visual monitoring. |

### Restricted Source Code

The STM32 and Raspberry Pi source files are not publicly shared in this repository. Their roles and implementation are described in the project documentation, while the repository focuses on the available Arduino, C#, and ESP32-CAM resources.

### LiDAR Mapping and Visualization

The project also includes a mapping subsystem in which distance measurements are collected during pan-and-tilt scanning and used to generate 2D maps and a basic 3D point-cloud visualization. The Raspberry Pi source code for this implementation is not publicly available.

## 📦 Setup

### Initial Arduino-Based Prototype

1. Connect the pan-tilt servo motors to the Arduino UNO.
2. Upload `pan_tilt_servo.ino` using the Arduino IDE.
3. Connect and configure the HC-05 Bluetooth modules.
4. Upload `movement_control.ino` to the movement-control Arduino.
5. Configure the ESP32-CAM using the CameraWebServer example.
6. Open the C# GUI project in Visual Studio.
7. Configure the correct COM ports and baud rates.
8. Test directional movement, pan-tilt control, and camera streaming.

### LiDAR Mapping Subsystem

1. Mount the VL53L0X sensor on the servo-based scanning mechanism.
2. Configure the Raspberry Pi Zero W for sensor-data acquisition.
3. Perform rotational scanning across the required angular positions.
4. Transmit the acquired distance measurements or converted coordinates to the PC.
5. Open the Processing sketch in the Processing IDE.
6. Configure the appropriate serial communication settings.
7. Run the sketch to visualize the scanned environment as a 2D map or 3D point cloud.

*The mapping setup requires the corresponding sensor interface, data-transmission implementation, and Processing sketch.*

## ⚙️ Problems Encountered and Solutions

| Problem Encountered | Solution / Corrective Action |
|---|---|
| ESP32-CAM experienced video lag, frequent disconnections, and heating. | Optimized camera resolution and frame rate; subsequently explored an upgraded Raspberry Pi-based architecture. |
| Bluetooth communication was limited to approximately 10–15 m. | Explored LoRa communication to improve the control range. |
| Sudden jerks and inconsistent motor movement. | Implemented smoother PWM control and integrated BTS7960 motor drivers. |
| Voltage fluctuations under motor load. | Upgraded the power system and improved voltage regulation. |
| VL53L0X sensor was detected over I2C but failed to provide reliable distance readings during testing. | Temporarily substituted an HC-SR04 ultrasonic sensor for distance measurement. |
| Acrylic chassis lacked sufficient mechanical strength. | Replaced the acrylic structure with plywood and a foam-board enclosure. |

## 📊 Project Outcomes

- Developed a mobile surveillance prototype with wireless movement control.
- Implemented camera-based remote monitoring and pan-tilt positioning.
- Evaluated Bluetooth and LoRa communication approaches.
- Integrated BTS7960 motor drivers for improved motor control.
- Developed a distance-scanning mechanism using a VL53L0X ToF sensor.
- Implemented Processing-based 2D mapping and basic 3D point-cloud visualization.
- Integrated a metal detection module for identifying nearby metallic objects.
- Improved mechanical stability through a track-belt mechanism and chassis redesign.

## 🚀 Future Scope

- AI-based object detection and classification.
- Machine-learning-based threat assessment.
- Improved 3D mapping accuracy and environmental reconstruction.
- Autonomous navigation and obstacle avoidance.
- Sensor fusion for improved environmental perception.
- Encrypted wireless communication and secure video streaming.
- GPS integration for location tracking.

## 🏆 Project Achievement
**Winner – Prototype Competition, KREATIVITY 2.0**
KIIT University Annual Project Expo, 2025.


This repository documents the project's development, publicly shareable source code, hardware architecture, mapping implementation, and technical documentation.
