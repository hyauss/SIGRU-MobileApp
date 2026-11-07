<div align="center">

# Plataforma Inteligente Mobile App

[![Flutter](https://img.shields.io/badge/Flutter-3.7%2B-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.7%2B-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Android](https://img.shields.io/badge/Android-Supported-3DDC84?logo=android&logoColor=white)](https://developer.android.com)
[![Bluetooth OBD-II](https://img.shields.io/badge/Bluetooth-OBD--II-0078D7?logo=bluetooth&logoColor=white)](https://en.wikipedia.org/wiki/On-board_diagnostics)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

Cross-platform mobile application for emergency responders and ambulance crews, featuring real-time dispatch alerts, Bluetooth OBD-II vehicle telemetry, and electronic hospital handoff.

</div>

## Table of Contents

- [About](#about)
- [Features](#features)
- [Built With](#built-with)
- [Getting Started](#getting-started)
- [Project Structure](#project-structure)
- [Team](#team)
- [License](#license)

## About

**Plataforma Inteligente Mobile App** is the mobile client for emergency responders and paramedics (SAMU / Emergency Fleet). Developed with Flutter, the application connects directly to the vehicle's onboard diagnostics port using Bluetooth Serial OBD-II readers to monitor real-time mechanical health, streams live GPS tracking data to the central dispatch console via WebSockets, and alerts paramedics of new emergency dispatches with audible audio cues and visual banners.

The application also streamlines the final leg of emergency response by providing a digital handoff interface to transfer vital victim signs and incident context directly to the receiving hospital team upon arrival.

## Features

- **Real-Time Emergency Dispatches:** Live incoming call alerts accompanied by audible alarm cues (`audioplayers`) and incident severity details.
- **OBD-II Bluetooth Telemetry:** Continuous connection to vehicle ELM327 OBD-II scanners via Bluetooth Serial to monitor engine speed, coolant temperature, and mechanical parameters.
- **Live Background Geolocation:** High-precision GPS streaming to central dispatchers via WebSocket channels.
- **Digital Patient Handoff:** Structured electronic handoff module to transfer victim vital data and field observations to receiving hospital staff.
- **Secure Token Storage:** Encrypted persistence of user credentials and JWT tokens using `flutter_secure_storage`.
- **Responsive Material 3 Design:** Custom medical UI theme optimized for high-stress operational use in daylight and low-light environments.

## Built With

- **Flutter & Dart 3.7+**
- **flutter_bluetooth_serial** for OBD-II vehicle hardware communication
- **web_socket_channel** for low-latency dispatch and GPS streaming
- **geolocator & geocoding** for location tracking and address resolution
- **audioplayers** for urgent dispatch notification alarms
- **flutter_secure_storage** for secure keychain token storage
- **provider** for reactive state management

## Getting Started

### Requirements

- Flutter SDK 3.7 or later
- Android Studio / Xcode configured with Flutter plugin
- Android device with Bluetooth enabled (for physical OBD-II pairing) or simulator

### Installation & Run

```bash
git clone https://github.com/hyauss/PlataformaInteligenteMobileApp.git
cd PlataformaInteligenteMobileApp/ambulance_monitor_app
flutter pub get
flutter run
```

## Project Structure

```
PlataformaInteligenteMobileApp/
├── ambulance_monitor_app/          Flutter mobile codebase
│   ├── lib/
│   │   ├── services/               WebSocket client, OBD-II Bluetooth reader, geolocation
│   │   ├── providers/              Authentication and emergency state management
│   │   ├── views/                  Dispatch notifications, victim handoff, telemetry dashboard
│   │   └── main.dart               Flutter entry point and route setup
│   ├── assets/
│   │   ├── imagens/                SAMU branding, vehicle status icons, medical kit assets
│   │   └── sounds/                 Emergency audio alert beeps (.mp3)
│   └── pubspec.yaml                Dependencies and asset declarations
└── handoff_app/                    UI prototypes and graphic assets for hospital handoff screens
```

## Team

<div align="center">
  <table>
    <tr>
      <td align="center" width="25%">
        <a href="https://github.com/hyauss"><img src="https://github.com/hyauss.png" width="90" alt="Vinicius Marques"/></a>
        <br/><sub><b>Vinicius Marques</b></sub><br/><br/>
        <a href="https://github.com/hyauss"><img src="https://skillicons.dev/icons?i=github" alt="GitHub"/></a>
        <a href="https://www.linkedin.com/in/vinicius-marques-966918274/"><img src="https://skillicons.dev/icons?i=linkedin" alt="LinkedIn"/></a>
      </td>
      <td align="center" width="25%">
        <a href="https://github.com/julia-petersen"><img src="https://github.com/julia-petersen.png" width="90" alt="Júlia Petersen"/></a>
        <br/><sub><b>Júlia Petersen</b></sub><br/><br/>
        <a href="https://github.com/julia-petersen"><img src="https://skillicons.dev/icons?i=github" alt="GitHub"/></a>
      </td>
      <td align="center" width="25%">
        <a href="https://github.com/RafaelMRos"><img src="https://github.com/RafaelMRos.png" width="90" alt="Rafael M. Ros"/></a>
        <br/><sub><b>Rafael M. Ros</b></sub><br/><br/>
        <a href="https://github.com/RafaelMRos"><img src="https://skillicons.dev/icons?i=github" alt="GitHub"/></a>
      </td>
      <td align="center" width="25%">
        <a href="https://github.com/gab080305"><img src="https://github.com/gab080305.png" width="90" alt="Gabriel Albertini"/></a>
        <br/><sub><b>Gabriel Albertini</b></sub><br/><br/>
        <a href="https://github.com/gab080305"><img src="https://skillicons.dev/icons?i=github" alt="GitHub"/></a>
      </td>
    </tr>
  </table>
</div>

## License

Released under the [MIT License](LICENSE). Copyright (c) 2026 Vinicius Marques, Júlia Petersen, Rafael M. Ros and Gabriel Albertini.
