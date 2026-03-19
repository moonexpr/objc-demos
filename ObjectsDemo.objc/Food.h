//
//  Food.h
//  ObjectsDemo.objc
//
//  Created by John Chandara on 3/19/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Food : NSObject

#pragma mark - Attributes
@property(nonatomic, copy) NSString *name;
@property(nonatomic, assign) bool consumed;
@end

NS_ASSUME_NONNULL_END
