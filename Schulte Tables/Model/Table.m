//
//  Table.m
//  Schulte Tables
//
//  Created by Alan Smithy on 25/12/14.
//  Copyright (c) 2014 Dr. Watson's Lab. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Table.h"

@interface Table ()
@property (nonatomic) int next;
@end

@implementation Table
-(void)reset {
    _next = 0;
}
-(BOOL)step {
    if (self.next >= 24) {
        return YES;
    }
    self.next++;
    return NO;
}
@end