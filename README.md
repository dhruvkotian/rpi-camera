# Raspberry Pi Headless Camera System

## Overview
A fully automated camera system that runs on Raspberry Pi without a GUI. The system starts on boot, opens a camera preview, and captures images when a GPIO button is pressed.

## Features
- Headless operation (no GUI)
- Auto-start on boot using systemd
- Real-time GPIO monitoring
- Image capture using libcamera

## Hardware Used
- Raspberry Pi
- Camera Module (OV5647 / Pi Camera)
- Push Button (GPIO input)

## How It Works
1. Raspberry Pi boots into CLI
2. systemd service starts camera script
3. Camera preview is launched
4. GPIO button press triggers image capture

---

## Setup
```bash
sudo cp service/camera.service /etc/systemd/system/
sudo systemctl enable camera.service
sudo systemctl start camera.service
```

---

## Project Images

### Camera 
![Camera lens and IR](images/camera.jpg)

![Display](images/display.jpg)

### Captured Images

![Fish eye](images/fish-eye.jpg)

![Zoomed-In](images/zoomed.jpg)

![IR-ON](images/ir-image.jpg)

---

## 👨‍💻 Author

Dhruv Kotian

---

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.


