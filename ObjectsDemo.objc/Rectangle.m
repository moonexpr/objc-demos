//
//  Rectangle.m
//  ObjectsDemo.objc
//
//  Created by John Chandara on 2/13/26.
//

#import "Rectangle.h"

@implementation Rectangle

// Convenience constructor
- (id)initWithHeight:(int)h width:(int)w {
    // Call parent constructor first.
    if (self = [super init]) {
        // This triggers if parent's constructor fails.
        self.height = h;
        self.width = w;
    }
    
    return self;
}

// Convenience constructor
- (id)initWithHeight:(int)h {
    self = [self initWithHeight:h width:20];
    
    return self;
}

- (id)initWithWidth:(int)w {
    self = [self initWithHeight:10 width:w];
    
    return self;
}

// Overrides the default init constructor from NSObject
- (id)init {
    self = [self initWithHeight:10 width:20];
            
    return self;
}

- (void)setWidth:(int)newWidth {
    width = newWidth;
}

- (void)setHeight:(int)newHeight {
    height = newHeight;
}

- (void)setHeight:(int)newHeight width:(int)newWidth {
    height = newHeight;
    width = newWidth;
}

- (int)width {
    return width;
}

- (int)height {
    return height;
}

- (int)getArea {
    return width * height;
}

- (NSString *)description {
    return [NSString stringWithFormat:@"Rectangle %dx%d", width, height];
}

// Overrides NSObject's dealloc impl.
- (void)dealloc {
    NSLog(@"%@ has been dealloc'd", self);
    
    // ARC must be disabled using '-fno-objc-arc' in build target for explicit deallocation.
    [super dealloc];
}
@end
