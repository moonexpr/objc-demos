//
//  Dog.m
//  ObjectsDemo.objc
//
//  Created by John Chandara on 3/19/26.
//

#import "Dog.h"

@implementation Dog

@synthesize age;

- (void)log {
    NSLog(@"This dog is %d years old.", age);
}

@end
