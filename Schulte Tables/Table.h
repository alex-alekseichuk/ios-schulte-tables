//
//  Table.h
//  Schulte Tables
//
//  Created by Alan Smithy on 25/12/14.
//  Copyright (c) 2014 Dr. Watson's Lab. All rights reserved.
//

#ifndef Schulte_Tables_table_h
#define Schulte_Tables_table_h

@interface Table : NSObject 
@property (nonatomic, readonly) int next;
-(void)reset;
-(BOOL)step;
@end


#endif
