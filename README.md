# react-native-signature-lite

Minimal, no-NDK signature capture for React Native 0.79+, Android 15 ready.

## Install
```
npm install ./react-native-signature-lite-1.1.0.tgz
cd ios && pod install
```

## Usage
```jsx
import React, { useRef } from 'react';
import { View, Button } from 'react-native';
import SignatureCapture from 'react-native-signature-lite';

export default function Demo() {
  const ref = useRef(null);
  return (
    <View style={{ flex: 1 }}>
      <SignatureCapture
        ref={ref}
        style={{ flex: 1, borderWidth: 1 }}
        strokeColor="#000"
        strokeWidth={3}
        onSaveEvent={(e) => console.log(e.nativeEvent.encoded.slice(0,40))}
      />
      <Button title="Save" onPress={() => ref.current?.saveImage()} />
      <Button title="Reset" onPress={() => ref.current?.resetImage()} />
    </View>
  );
}
```
