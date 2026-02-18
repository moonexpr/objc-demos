//
//  Computer.m
//  ObjectsDemo.objc
//
//  Created by John Chandara on 2/18/26.
//

#import "Computer.h"

@implementation Computer

- (void)setChip:(Chip *)newChip {
    // Claims ownership of newChip
    [newChip retain];
    
    // Release the old chip from our ownership.
    [chip release];
    
    chip = newChip;
}

- (Chip *)chip {
    return chip;
}

- (void)dealloc {
    // Call parent's dealloc, first.
    [super dealloc];
    
    // Dealloc chip inside computer.
    [chip release];
}

@end
