import React, { forwardRef, useImperativeHandle } from 'react';
import { requireNativeComponent, UIManager, findNodeHandle, Platform } from 'react-native';

const COMPONENT_NAME = 'RNSignatureCapture';
const Native = requireNativeComponent(COMPONENT_NAME);

function sendCommand(nodeHandle, commandName) {
  if (!nodeHandle) return;
  const managerConfig = UIManager.getViewManagerConfig
    ? UIManager.getViewManagerConfig(COMPONENT_NAME)
    : UIManager[COMPONENT_NAME];

  const commands = managerConfig?.Commands || managerConfig;
  const commandId = commands?.[commandName];
  if (typeof commandId === 'number') {
    UIManager.dispatchViewManagerCommand(nodeHandle, commandId, []);
  } else {
    UIManager.dispatchViewManagerCommand(nodeHandle, commandName, []);
  }
}

const SignatureCapture = forwardRef((props, ref) => {
  let nativeRef = null;

  useImperativeHandle(ref, () => ({
    saveImage: () => {
      const node = findNodeHandle(nativeRef);
      sendCommand(node, 'save');
    },
    resetImage: () => {
      const node = findNodeHandle(nativeRef);
      sendCommand(node, 'reset');
    },
  }));

  return <Native ref={(r) => (nativeRef = r)} {...props} />;
});

export default SignatureCapture;
