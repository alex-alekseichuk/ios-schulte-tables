//
//  ViewController.m
//  Schulte Tables
//
//  Created by Alan Smithy on 25/12/14.
//  Copyright (c) 2014 Dr. Watson's Lab. All rights reserved.
//

#import "TableViewController.h"
#import "TableView.h"
#import "Table.h"

@interface TableViewController ()
@property (weak, nonatomic) IBOutlet TableView *tableView;
@property (weak, nonatomic) IBOutlet UILabel *lblNext;
@property (strong, nonatomic) Table *table;
@property (nonatomic) int current;

@end

@implementation TableViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    UIColor *color = [[UIColor alloc] initWithRed: 0.102 green: 0.737 blue: 0.612 alpha: 1.0];
    self.view.backgroundColor = color;
    self.current = -1;
    self.lblNext.text = [NSString stringWithFormat:@"%d", self.table.next + 1];
}

- (Table *)table
{
    if (!_table) {
        _table = [[Table alloc] init];
        [_table reset];
    }
    return _table;
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (IBAction)tap:(UITapGestureRecognizer *)sender {
    if (sender.state == UIGestureRecognizerStateEnded) {
        [_tableView showCell:self.current withState:CELL_NORMAL];
        if (self.current == _table.next) {
            if ([_table step]) {
                // finished
                self.lblNext.text = @"Finished!";
            } else {
                self.lblNext.text = [NSString stringWithFormat:@"%d", self.table.next + 1];
            }
        }
    }
}
- (void)touchesBegan:(NSSet *)touches withEvent:(UIEvent *)event {
    UITouch *touch = [touches anyObject];
    CGPoint touchLocation = [touch locationInView:_tableView];
    int index = [_tableView indexOfPoint:touchLocation];
    if (index != self.current) {
        [_tableView showCell:self.current withState:CELL_NORMAL];
    }
    self.current = index;
    [_tableView showCell:self.current withState:(self.current == _table.next ? CELL_CLICK : CELL_WRONG)];
}
- (void)touchesEnded:(NSSet *)touches withEvent:(UIEvent *)event {
    [_tableView showCell:self.current withState:CELL_NORMAL];
}
- (void)touchesCancelled:(NSSet *)touches withEvent:(UIEvent *)event {
    [_tableView showCell:self.current withState:CELL_NORMAL];
}

@end
