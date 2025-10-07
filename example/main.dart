import 'package:vatcheckapi/vatcheckapi.dart';
void main() async { final v = VatcheckapiClient('KEY'); print(await v.validate('DE123456789')); }
