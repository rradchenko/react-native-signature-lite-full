import * as React from 'react';
import { ViewProps } from 'react-native';

export interface SaveEvent {
  encoded: string; // base64 PNG
  pathName?: string;
  width: number;
  height: number;
}

export interface DragEvent {
  dragged: boolean;
}

export interface SignatureCaptureProps extends ViewProps {
  saveImageFileInExtStorage?: boolean;
  showNativeButtons?: boolean;
  showTitleLabel?: boolean;
  viewMode?: 'portrait' | 'landscape';
  minStrokeWidth?: number;
  maxStrokeWidth?: number;
  strokeColor?: string;
  backgroundColor?: string;
  onSaveEvent?: (e: { nativeEvent: SaveEvent }) => void;
  onDragEvent?: (e: { nativeEvent: DragEvent }) => void;
}

export interface SignatureCaptureRef {
  saveImage: () => void;
  resetImage: () => void;
}

declare const SignatureCapture: React.ForwardRefExoticComponent<
  SignatureCaptureProps & React.RefAttributes<SignatureCaptureRef>
>;

export default SignatureCapture;
