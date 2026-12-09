## Problems Encountered and Solutions Implemented

| Problem Encountered | Solution / Corrective Action |
|---|---|
| ESP32-CAM experienced video lag, frequent disconnections, and heating during operation. | Optimized camera resolution and frame rate. The system was subsequently upgraded to a Raspberry Pi Zero W-based architecture for improved processing and system integration. |
| Bluetooth communication was limited to approximately 10–15 m. | Explored LoRa communication to improve the control range in remote operating environments. |
| Sudden jerks and inconsistent movement of the motors. | Implemented smoother PWM control and integrated BTS7960 motor drivers for improved motor control. |
| Voltage fluctuations and power drops under motor load. | Upgraded the power supply to a 12 V battery system and improved voltage regulation for stable operation. |
| VL53L0X ToF sensor was detected over I2C but failed to provide reliable distance readings. | Temporarily substituted an HC-SR04 ultrasonic sensor for distance measurement during testing. |
| Acrylic chassis lacked sufficient mechanical strength for the prototype. | Replaced the acrylic structure with a stronger plywood chassis and added a foam-board enclosure. |
