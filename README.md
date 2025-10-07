# vatcheckapi (Dart)

- Website: https://vatcheckapi.com
- Docs: https://vatcheckapi.com/docs/

## Install
```yaml
dependencies:
  vatcheckapi: ^0.1.0
```

## Examples
```dart
final v = VatcheckapiClient('KEY');
await v.status();
await v.validate('DE123456789');
```
