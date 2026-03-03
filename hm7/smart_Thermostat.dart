import 'Device.dart';

class SmartThermostat extends Device {
  int temperature;
  String name;
  SmartThermostat(this.name, this.temperature) : super(name);

  @override
  void turnOn() {
    print('Thermostat $name is ON');
  }

  @override
  void turnOff() {
    print('Thermostat $name is OFF');
  }

  @override
  void showInfo() {
    print(
      '\nDevice: $name'
      '\nTemperature: $temperature C'
    );
  }
}