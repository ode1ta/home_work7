import 'Device.dart';
import 'Adjustable.dart';
import 'BatteryPowered.dart';

class SmartLamp extends Device with BatteryPowered implements Adjustable {
  int brightness;
  String name;
  
  SmartLamp(this.name, this.brightness) : super(name);

  @override
  void decrease() {
    if (brightness <= 10) {
      brightness = 0;
    } else {
      brightness -= 10;
    }
    print('Lamp $name brightness decreased to $brightness%');
  }

  @override
  void increase() {
    if (brightness >= 90) {
      brightness = 100;
    } else {
      brightness += 10;
    }
    print('Lamp $name brightness increased to $brightness%');
  }

  @override
  void turnOff() {
    print('Lamp $name is OFF');
  }

  @override
  void turnOn() {
    print('Lamp $name is ON');
  }

  @override
  void showInfo() {
    print(
      '\nDevice: $name'
      '\nBrightness: $brightness%'
    );
  }
}