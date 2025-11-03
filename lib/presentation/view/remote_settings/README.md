# Remote Settings Module

## Overview
Complete implementation of Remote Settings feature with tabbed interface for managing inverter configurations.

## Files Created

### Models
- `register_field_model.dart` - Individual field model (register, value, unit, read/write)
- `remote_settings_model.dart` - Complete settings model with sections

### Repository
- `remote_settings_repository.dart` - API integration
  - `getRegisterMap()` - Fetch available fields
  - `getRemoteSettingsValues()` - Get current values
  - `setRemoteSettings()` - Update values

### State Management
- `remote_settings_state.dart` - State model
- `remote_settings_cubit.dart` - Business logic

### UI Components
- `remote_settings_screen.dart` - Main screen with responsive layout
- `components/remote_settings_tabs.dart` - Tab navigation (horizontal/vertical)
- `components/remote_settings_section_content.dart` - Section content with forms

## Features
✅ Tabbed interface for different sections
✅ Read-only fields display
✅ Editable fields with validation
✅ Update functionality
✅ Loading states
✅ Error handling
✅ Success messages
✅ Responsive design (mobile + desktop)
✅ Auto-refresh after update

## Usage

### Navigation to Remote Settings

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => RemoteSettingsScreen(
      serialNumber: '2342-23820000PH',
      memberId: 'progziel01',
    ),
  ),
);
```

### Sections Included
1. **Battery Setting** - Battery type, capacity, efficiency, Tempco
2. **Network Setting** - SSID, Wi-Fi password
3. **Grid Settings** - Frequency, voltage, delays, thresholds
4. **Feature Setting** - HVRT, LVRT, Derated power, Island detection
5. **Advance Setting** - Power control, meter location, reactive power
6. **Runtime Data** - PV, Grid, Battery, Load (Read-only)

## API Endpoints

```
GET  /modbus/register-map
GET  /modbus/sn/:memberId/read?registers=xxx
POST /modbus/sn/:memberId/write
```

## Example Update Request
```json
{
  "registers": {
    "5002": 5200,
    "5003": 4800
  }
}
```

