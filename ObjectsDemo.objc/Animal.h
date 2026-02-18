//
//  Animal.h
//  ObjectsDemo.objc
//
//  Created by John Chandara on 2/18/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface Animal : NSObject {
    int age;
    int height;
    NSString *name;
}

@property int age;
@property int height;
@property(retain) NSString *name;

@end

NS_ASSUME_NONNULL_END
