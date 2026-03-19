//
//  Person.m
//  ObjectsDemo.objc
//
//  Created by John Chandara on 3/19/26.
//

#import "Person.h"

@implementation Person

/** Default Constuctor */
- (instancetype)initWithName:(NSString *)name
                         age:(NSInteger)age
                      gender:(NSString *)gender {
    self = [super init];
    if (self) {
        NSParameterAssert(name.length > 0);
        _name = [name copy];
        _gender = [gender copy];
        _age = age;
        _breakfast = [[Food alloc] init];
        
    }
    return self;
}

/** Convenience Constuctors */
- (instancetype)init {
    return [self initWithName:@"JC" age:25 gender:@"Man"];
}

- (instancetype)initWithName:(NSString *)name {
    return [self initWithName:name age:0 gender:@"Unknown"];
}

- (instancetype)initWithName:(NSString *)name age:(NSInteger)age {
    return [self initWithName:name age:age gender:@"Unknown"];
}


/** Implement LoggingProtocol.log method */
- (NSString *)description {
    return [NSString stringWithFormat:@"%@ (%ld years old) identifies as %@.%@",
            _name, (long)_age, _gender,
            (_breakfast.consumed ? @"" : [NSString stringWithFormat:@" They are eating a %@.", _breakfast.name])
    ];
}

- (void)log {
    NSLog(@"%@", self);
}

@end
