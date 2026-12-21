# 📱 CarCentric Client — Flutter Multi-Platform App

This directory manages the CarCentric cross-platform application interface layer, serving a single-codebase experience across Android, iOS, and Web layouts for picking, tracking, and renting vehicles.

## 🧰 Tech Stack
* **Language**: Dart (Flutter SDK)
* **Target Configurations**: Android (Material 3), iOS (Cupertino), and HTML5 Canvas engines for Web browsers.
* **Network Client Engine**: **Dio** client configured with global logging and token injection interceptors.
* **State Management Architecture**: Flutter Bloc ^9.1.4

## ⚡ Core Implementations

### 1. Multi-Platform Web Adaptability
* Configured with explicit origin permissions bypassing standard browser Cross-Origin Resource Sharing (CORS) roadblocks during communication with the CarCentric NestJS engine.

### 2. Secure Network Interceptors
* Custom API pipeline attaching authorization variables automatically:
[Flutter Action] -> [Dio Interceptor injects "Bearer <JWT>"

* Built-in error catching dealing securely with expired session payloads.

### 3. Responsive State & Theme Synchronization
* Synchronizes UI preference layers (dark mode toggles, color parameters) to the cloud in real-time, retaining custom profiles across web setups and mobile environments instantly.

## 🚀 Development Setup

### 1. Prerequisites
Ensure the Flutter SDK is installed and configured on your system paths (`flutter doctor` should show no errors).

### 2. Set Up API Connection Base URLs
Due to network isolation on test environments, point your network layer base URL to the matching target string:
`http://localhost:3000`
* **Physical Hardware / Flutter Web**: Use your computer's local network IP (e.g., `http://1.xx`)

### 3. Build & Run
```bash
flutter pub get
flutter run
```
