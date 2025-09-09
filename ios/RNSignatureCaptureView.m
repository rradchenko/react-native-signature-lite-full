#import "RNSignatureCaptureView.h"

@implementation RNSignatureCaptureView {
  CGPoint _lastPoint;
}

- (instancetype)initWithFrame:(CGRect)frame {
  if ((self = [super initWithFrame:frame])) {
    _path = [UIBezierPath bezierPath];
    _path.lineWidth = 2.0;
    _strokeColor = [UIColor blackColor];
    _strokeWidth = 2.0;
    self.backgroundColor = [UIColor whiteColor];
  }
  return self;
}

- (void)drawRect:(CGRect)rect {
  [self.backgroundColor setFill];
  UIRectFill(rect);
  [_strokeColor setStroke];
  _path.lineWidth = _strokeWidth;
  [_path stroke];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
  UITouch *touch = [touches anyObject];
  _lastPoint = [touch locationInView:self];
  [_path moveToPoint:_lastPoint];
  if (self.onDragEvent) self.onDragEvent(@{ @"dragged": @YES });
  [self setNeedsDisplay];
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
  UITouch *touch = [touches anyObject];
  CGPoint p = [touch locationInView:self];
  [_path addLineToPoint:p];
  _lastPoint = p;
  if (self.onDragEvent) self.onDragEvent(@{ @"dragged": @YES });
  [self setNeedsDisplay];
}

- (void)reset {
  [_path removeAllPoints];
  [self setNeedsDisplay];
}

- (NSString *)toBase64 {
  if (self.bounds.size.width <= 0 || self.bounds.size.height <= 0) return @"";
  UIGraphicsBeginImageContextWithOptions(self.bounds.size, YES, 0);
  [self.layer renderInContext:UIGraphicsGetCurrentContext()];
  UIImage *img = UIGraphicsGetImageFromCurrentImageContext();
  UIGraphicsEndImageContext();
  NSData *data = UIImagePNGRepresentation(img);
  return [data base64EncodedStringWithOptions:0];
}

@end
