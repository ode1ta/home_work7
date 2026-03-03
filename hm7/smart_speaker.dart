import 'Device.dart';
import 'Adjustable.dart';
import 'BatteryPowered.dart';

class SmartSpeaker extends Device with BatteryPowered implements Adjustable {
  int volume;
  String name;

  SmartSpeaker(this.name, this.volume) : super(name);

  @override
  void turnOn() {
    print('Speaker $name is ON'); 
  }

  @override
  void turnOff() {
    print('Speaker $name is OFF');
  }

  @override
  void increase() {
    if (volume >= 95) {
      volume = 100;
    } else {
      volume += 5;
    }
    print('Speaker $name volume increased to $volume');
  }

  @override
  void decrease() {
    if (volume <= 5) {
      volume = 0;
    } else {
      volume -= 5;
    }
    print('Speaker $name volume decreased to $volume');
  }

  @override
  void showInfo() {
    print(
      '\nDevice: $name'
      '\nVolume: $volume'
    );
  }
}