//
//  TableView.h
//  Schulte Tables
//
//  Created by Alan Smithy on 25/12/14.
//  Copyright (c) 2014 Dr. Watson's Lab. All rights reserved.
//

#import <UIKit/UIKit.h>

enum {
    CELL_NORMAL,
    CELL_CLICK,
    CELL_WRONG
};

@interface TableView : UIView
-(int)indexOfPoint:(CGPoint)point;
-(void)showCell:(int)index withState:(int)state;
@end
