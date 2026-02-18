//
//  Chip.m
//  ObjectsDemo.objc
//
//  Created by John Chandara on 2/18/26.
//

#import "Chip.h"

@implementation Chip

// Override NSObject::description
- (NSString *)description {
    return @"This is a chip.";
}

// Override NSObject::dealloc
- (void)dealloc {
    // Call parent dealloc before doing anything.
    [super dealloc];
    NSLog(@"Chip has been dealloc'd");
}

@end
