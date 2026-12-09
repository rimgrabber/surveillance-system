# LiDAR-style 3D Mapping

Real-time 3D point-cloud viewer for the pan-tilt scanning rig. Runs on a PC with
[Processing](https://processing.org/) (Serial library is bundled); it does not run on the Pi.

## Pipeline
1. `firmware/pan_tilt_control` sweeps pan (0-120 deg) and tilt (20-90 deg) in 2 deg steps,
   reads the distance sensor, and prints `x,y,z` (metres) over serial at 115200 baud.
2. `mapping_3d/mapping_3d.pde` reads those lines, scales them (x200), and draws the cloud.
   Points are coloured by height (blue = low, red = high); the view rotates slowly.
3. A `SCAN_DONE` line marks the end of each sweep (ignored by the viewer).

## Run it
1. Upload the scan sketch to the Arduino and connect it by USB.
2. Open `mapping_3d/mapping_3d.pde` in Processing.
3. Set the serial port in `setup()`; `println(Serial.list())` shows the options.
4. Close the Arduino Serial Monitor (it holds the port), then press Run.

## Data format
One point per line: `x,y,z` in metres, e.g. `0.42,0.87,0.12`.
Valid range is 0.02-2.0 m; out-of-range readings are skipped on the Arduino side.

## Settings worth tuning
| Where | Setting | Effect |
|---|---|---|
| Arduino | `panOffset`, `tiltOffset` | Re-centres the angles for your mounting |
| Arduino | step size / `delay()` | Scan speed vs. point density |
| Processing | `x *= 200` etc. | Zoom |
| Processing | `40000` | Max points kept |

## Troubleshooting
| Symptom | Likely cause |
|---|---|
| Blank window | Wrong port, or Serial Monitor still open |
| Cloud off-screen or tiny | Adjust the `*= 200` scale or `translate()` depth |
| Scattered noise | Sensor reflectivity/echo issues; narrow `minRange`/`maxRange` |

## Limitation
The scan uses an HC-SR04 ultrasonic sensor. The VL53L0X ToF sensor was detected on I2C
but did not give reliable readings, so true LiDAR-style accuracy is future work. The 3D map
is a sequential-sweep point cloud, not SLAM.
