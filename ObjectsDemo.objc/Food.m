//
//  Food.m
//  ObjectsDemo.objc
//
//  Created by John Chandara on 3/19/26.
//

#import "Food.h"

@implementation Food

- (instancetype)init {
    self = [super init];
    self.name = @"Cookie";
    self.consumed = false;

    return self;
}

@end
