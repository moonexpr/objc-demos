//
//  LoggingProtocol.h
//  ObjectsDemo.objc
//
//  Created by John Chandara on 3/19/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/**
 A protocol is essentially a programming interface for Obj-C classes; it's a purely a specification and no implementation.
 */
@protocol LoggingProtocol <NSObject>
- (void)log;
@end

NS_ASSUME_NONNULL_END
