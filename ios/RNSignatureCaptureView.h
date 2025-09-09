#import <UIKit/UIKit.h>
#import <React/RCTComponent.h>

@interface RNSignatureCaptureView : UIView

@property (nonatomic, strong) UIBezierPath *path;
@property (nonatomic, strong) UIColor *strokeColor;
@property (nonatomic, assign) CGFloat strokeWidth;

@property (nonatomic, copy) RCTBubblingEventBlock onSaveEvent;
@property (nonatomic, copy) RCTBubblingEventBlock onDragEvent;

- (void)reset;
- (NSString *)toBase64;

@end
