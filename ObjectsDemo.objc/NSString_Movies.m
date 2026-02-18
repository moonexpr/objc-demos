//
//  NSString_Movies.m
//  ObjectsDemo.objc
//
//  Created by John Chandara on 2/18/26.
//

#import "NSString_Movies.h"

@implementation NSString (Movies)

- (BOOL)isAMovie {
    if ([self hasSuffix:@".mov"]) return YES;
    if ([self hasSuffix:@".mp4"]) return YES;
    if ([self hasSuffix:@".flv"]) return YES;

    return NO;
}
@end
