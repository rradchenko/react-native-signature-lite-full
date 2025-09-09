#import <React/RCTViewManager.h>
#import <React/RCTUIManager.h>
#import "RNSignatureCaptureView.h"

@interface RNSignatureCaptureManager : RCTViewManager
@end

@implementation RNSignatureCaptureManager

RCT_EXPORT_MODULE(RNSignatureCapture)

- (UIView *)view {
  return [RNSignatureCaptureView new];
}

RCT_EXPORT_VIEW_PROPERTY(onSaveEvent, RCTBubblingEventBlock)
RCT_EXPORT_VIEW_PROPERTY(onDragEvent, RCTBubblingEventBlock)
RCT_EXPORT_VIEW_PROPERTY(strokeColor, UIColor)
RCT_EXPORT_VIEW_PROPERTY(strokeWidth, CGFloat)
RCT_EXPORT_VIEW_PROPERTY(backgroundColor, UIColor)

RCT_EXPORT_METHOD(save:(nonnull NSNumber *)reactTag) {
  [self.bridge.uiManager addUIBlock:^(__unused RCTUIManager *uiManager, NSDictionary<NSNumber *, UIView *> *viewRegistry) {
    RNSignatureCaptureView *view = (RNSignatureCaptureView *)viewRegistry[reactTag];
    if (!view || ![view isKindOfClass:[RNSignatureCaptureView class]]) return;
    NSString *b64 = [view toBase64];
    if (view.onSaveEvent) {
      view.onSaveEvent(@{ @"encoded": b64,
                          @"width": @(view.bounds.size.width),
                          @"height": @(view.bounds.size.height) });
    }
  }];
}

RCT_EXPORT_METHOD(reset:(nonnull NSNumber *)reactTag) {
  [self.bridge.uiManager addUIBlock:^(__unused RCTUIManager *uiManager, NSDictionary<NSNumber *, UIView *> *viewRegistry) {
    RNSignatureCaptureView *view = (RNSignatureCaptureView *)viewRegistry[reactTag];
    if (!view || ![view isKindOfClass:[RNSignatureCaptureView class]]) return;
    [view reset];
  }];
}

@end
