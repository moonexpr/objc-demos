//
//  Dog.h
//  ObjectsDemo.objc
//
//  Created by John Chandara on 3/19/26.
//

#import <Foundation/Foundation.h>
#import "LoggingProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface Dog : NSObject <LoggingProtocol> {
  @private
    int age;
}

@property int age;
@end

NS_ASSUME_NONNULL_END
