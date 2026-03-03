import 'Device.dart';
import 'Adjustable.dart';
import 'BatteryPowered.dart';
import 'Smart_lamp.dart';
import 'Smart_Speaker.dart';
import 'Smart_Thermostat.dart';

void main() {
  List<Device> devices = [
    SmartLamp("Hool Lamp", 50),
    SmartSpeaker("Kitchen Speaker", 30),
    SmartThermostat("Bedroom Thermostat", 22),
  ];

  for (var device in devices) {
    device.showInfo();
    device.turnOn();

    if (device is Adjustable) {
      (device as Adjustable).increase();
    }

    if (device is BatteryPowered) {
      (device as BatteryPowered).showBattery();
    }

    print('----------------------');
  }

  print('All devices processed.');
}