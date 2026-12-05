//
//  TableView.m
//  Schulte Tables
//
//  Created by Alan Smithy on 25/12/14.
//  Copyright (c) 2014 Dr. Watson's Lab. All rights reserved.
//

#import "TableView.h"

@interface TableView ()
@property (nonatomic) int state;
@property (nonatomic) int index;
@end

@implementation TableView

-(int)indexOfPoint:(CGPoint)point {
    float wCell = self.bounds.size.width / 5;
    float hCell = self.bounds.size.height / 5;
    int x = point.x / wCell;
    int y = point.y / hCell;
    if (x >= 5) x = 4;
    if (y >= 5) y = 4;
    return y * 5 + x;
}

-(void)showCell:(int)index withState:(int)state {
    self.state = state;
    if (state == CELL_NORMAL) {
        self.index = -1;
    } else {
        self.index = index;
    }

    float wCell = self.bounds.size.width / 5;
    float hCell = self.bounds.size.height / 5;
    int x = index % 5;
    int y = index / 5;
    
    [self setNeedsDisplayInRect:CGRectMake(x * wCell, y * hCell, wCell, hCell)];
}

// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    NSLog(@"drawRect");
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGRect rectBounds = self.bounds;
    
    UIColor *bgColorNormal = [UIColor whiteColor];
    CGContextSetFillColorWithColor(context, bgColorNormal.CGColor);
    CGContextFillRect(context, rectBounds);

    UIColor *bgColorActive = self.state == CELL_CLICK ? [UIColor greenColor] : [UIColor redColor];
    
    UIColor *frameColor = [UIColor lightGrayColor];
    CGContextSetLineWidth(context, 1.0);
    UIColor *textColor = [UIColor blackColor];
    float d = rectBounds.size.width / 5;
    
    for (int y = 0; y < 5; ++y) {
        for (int x = 0; x < 5; ++x) {
            int index = y * 5 + x;
            CGRect rectCell = CGRectMake(x * d, y * d, d, d);

            if (index == self.index && self.state != CELL_NORMAL) {
                CGContextSetFillColorWithColor(context, bgColorActive.CGColor);
            } else {
                CGContextSetFillColorWithColor(context, bgColorNormal.CGColor);
            }
            CGContextFillRect(context, rectCell);

            CGContextSetStrokeColorWithColor(context, frameColor.CGColor);
            CGContextStrokeRect(context, rectCell);
            
            NSMutableParagraphStyle *paragraphStyle = [[NSMutableParagraphStyle alloc] init];
            paragraphStyle.alignment = NSTextAlignmentCenter;

            UIFont *labelFont = [UIFont systemFontOfSize:d * 0.4];
            
            NSAttributedString *labelText = [[NSAttributedString alloc] initWithString:[NSString stringWithFormat:@"%d", 1 + index]
                                                                            attributes:@{NSParagraphStyleAttributeName: paragraphStyle,
                                                                                         NSFontAttributeName: labelFont,
                                                                                         NSForegroundColorAttributeName: textColor}];
            
            CGRect textBounds;
            textBounds.origin = CGPointMake(x * d, y * d + d/2 - labelText.size.height / 2);
            textBounds.size = CGSizeMake(d, d);
            
            [labelText drawInRect:textBounds];
        }
    }
    
}

@end
