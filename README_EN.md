# Bypass Charging Magisk Module

This is a Magisk module for Android devices that utilizes Qualcomm kernel interfaces to implement Bypass Charging (Stop Charging / Idle Mode).

## 🔋 Features

This module is primarily used to stop battery charging while connected to a charger, powering the device directly from the power adapter (if hardware supported). This is often called "Bypass Charging" or "Game Mode Power", which helps to:
- Reduce device temperature during gaming or high load.
- Extend battery life and reduce battery cycles.

The module runs automatically and updates its status in the Magisk/KSU Manager module description:
- 🟢 **Running (80% Bypass Active)**: Indicates that bypass mode is enabled.
- 🔴 **Paused (Resumed Normal Charging)**: Indicates that the module is temporarily disabled and normal charging is active.

## ⚠️ Requirements & Compatibility

1. **Root Access**: Magisk or KernelSU is required.
2. **Kernel Support**: Your device kernel must support the `/sys/class/qcom-battery/night_charging` interface.
   - The installation process will automatically check for this interface. If it does not exist, the module will refuse to install.

## 📥 Installation

1. Download the latest Release zip package.
2. Open the Magisk / KernelSU app.
3. Go to the "Modules" page and tap "Install from storage".
4. Select the downloaded zip file.
5. Wait for the installation to complete and reboot your device.

## ⚙️ How to Use

Once installed and rebooted, the module takes effect automatically (checking status every 30 seconds).

### Temporarily Disable Bypass
If you want to temporarily resume normal charging (e.g., when battery is too low):
1. Open the Magisk / KernelSU app.
2. Go to the "Modules" page.
3. Find the "Bypass Charging" module and toggle the switch to **OFF** (Disable).
   - Magisk will automatically create a `disable` file in the module directory.
4. The module will detect the change within approximately 30 seconds and resume normal charging (no reboot required).

### Re-enable
Simply toggle the module switch back on:
1. In the Magisk / KernelSU app modules page, toggle the switch to **ON**.
2. The module will detect this within approximately 30 seconds and re-enable bypass mode.

## 🔒 Permissions
The script attempts to lock the permissions of the interface file to prevent the system or other apps from accidentally modifying the charging state.

## Disclaimer
This module involves modifying kernel parameters. While generally safe, the author is not responsible for any hardware damage, data loss, or system instability caused by using this module. Use at your own risk.
