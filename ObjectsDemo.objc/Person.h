//
//  Person.h
//  ObjectsDemo.objc
//
//  Created by John Chandara on 3/19/26.
//

#import <Foundation/Foundation.h>

#import "LoggingProtocol.h"
#import "Food.h"

NS_ASSUME_NONNULL_BEGIN
typedef NS_ENUM(NSInteger, PersonGender) {
    PersonGenderUnknown,
    PersonGenderMan,
    PersonGenderWoman,
    PersonGenderNonBinary,
};

@interface Person : NSObject <LoggingProtocol>

#pragma mark - Attributes
@property(nonatomic, copy) NSString *name;
@property(nonatomic, copy) NSString *gender;
@property(nonatomic, strong) Food *breakfast;
@property(nonatomic) NSInteger age;

#pragma mark - Initializers
- (instancetype)init;
- (instancetype)initWithName:(NSString *)name;
- (instancetype)initWithName:(NSString *)name age:(NSInteger)age;
- (instancetype)initWithName:(NSString *)name
                         age:(NSInteger)age
                      gender:(NSString *)gender NS_DESIGNATED_INITIALIZER;

@end

NS_ASSUME_NONNULL_END
