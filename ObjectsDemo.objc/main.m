//
//  main.m
//  ObjectsDemo.objc
//
//  Created by John Chandara on 2/13/26.
//

#import <Foundation/Foundation.h>

#import "Rectangle.h"
#import "Animal.h"
#import "Computer.h"
#import "Dog.h"
#import "NSString_Movies.h"
#import "Person.h"
#import "Food.h"


#define _DSYMB(name) name##_main

#define DEFINE_DEMO(name) void _DSYMB(name)(int argc, const char *argv[])
#define DECLARE_DEMO(name) DEFINE_DEMO(name);
#define START_DEMO(name) _DSYMB(name)(argc, argv);

#define L(obj) NSLog(@"%@ [rc=%lu]", obj, obj.retainCount);

// Declare these symbols so main knows what we're talking about!

/* Demos created on February 18th, 2025 */
DECLARE_DEMO(fast_enumeration)
DECLARE_DEMO(rectangle)
DECLARE_DEMO(arrays)
DECLARE_DEMO(dictionaries)
DECLARE_DEMO(mutable_string)
DECLARE_DEMO(mutable_arrays)
DECLARE_DEMO(memory_management)
DECLARE_DEMO(memory_autorelease)
DECLARE_DEMO(ownership)
DECLARE_DEMO(declared_properties)
DECLARE_DEMO(class_categories)
DECLARE_DEMO(dot_syntax)

/* Demos created on March 19th, 2025 */
DECLARE_DEMO(nsnumber)
DECLARE_DEMO(selectors)
DECLARE_DEMO(protocols)
DECLARE_DEMO(protocols_with_ids)
DECLARE_DEMO(kv_coding)
DECLARE_DEMO(kv_paths)

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        // Call one of the demo entry points to exercise the code
        START_DEMO(kv_paths);
    }
    return EXIT_SUCCESS;
}

DEFINE_DEMO(kv_paths) {
    Person *me = [[Person alloc] init];
    
    // setValue forKey allows use to query the key-value path using the instance variable's name followed by a path deliniated using periods.
    [me setValue:@"Breakfast Burrito" forKeyPath:@"breakfast.name"];
    NSLog(@"%@", [me valueForKeyPath:@"breakfast.name"]);
    
    [me log];
    
    // Make sure to release the object when we're done even though we're using ARC.
    [me release];
}

DEFINE_DEMO(kv_coding) {
    Person *me = [[Person alloc] init];
    
    // setValue looks-up an instance variable and replaces its value.
    [me setValue:@"CH" forKey:@"name"];
    [me log];
    
    // valueForKey method looks up the instance variable.
    NSLog(@"%@'s gender is: %@", [me valueForKey:@"name"], [me valueForKey:@"gender"]);
    
    // setValuesForKeysWithDictionary replaces many instance vars looked up using the keys as the variables and the values as the new data.
    [me setValuesForKeysWithDictionary:@{
        @"name": @"Samwise",
        @"age": [NSNumber numberWithInt:98],
        @"gender": @"Clown",
    }];
    [me log];

    NSDictionary *dict =  [me dictionaryWithValuesForKeys:@[@"name", @"age"]];
    L(dict);
}

void checkProtocolConfirmity(NSObject *o, Protocol *p) {
    if ([o conformsToProtocol:p]) {
        NSLog(@"%@ conforms to %@!", [o className], [p className]);
    } else {
        NSLog(@"Error! %@ does not conforms to %@!", [o className], [p className]);
    }
}

DEFINE_DEMO(protocols_with_ids) {
    Person *me = [[Person alloc] init];
    id id_person;
    id_person = me;
    [id_person log];

    id<LoggingProtocol> id_logger;
    id_logger = me;
    [id_logger log];
    
    Dog *dog = [[Dog alloc] init];
    Computer *computer = [[Computer alloc] init];
    
    checkProtocolConfirmity(me, @protocol(LoggingProtocol));
    checkProtocolConfirmity(dog, @protocol(LoggingProtocol));
    checkProtocolConfirmity(computer, @protocol(LoggingProtocol));

    [me release];
    
}

DEFINE_DEMO(protocols) {
    Dog *dog = [[Dog alloc] init];
    [dog setAge:10];
    [dog log];
}

DEFINE_DEMO(selectors) {
    NSMutableArray *array =
        [NSMutableArray arrayWithObjects:@"Yoda", @"Jedi", @"Darth Vader", nil];
    SEL message = @selector(addObject:);

    // Print out our work
    L(array);

    // Test if the object implements the 'addObject' method.
    if ([array respondsToSelector:message]) {
        // [array addObject:@"Sith Lord"];
        [array performSelector:message withObject:@"Sith Lord"];
    }

    // Print out our work
    L(array);

    /**
     Example of how to declare a method that uses Selector parameters
     @interface Computer : NSObject {
         Chip *chip;
     }

     - (void)someMethod:(SEL)someSelector;
     */
}

DEFINE_DEMO(nsnumber) {
    NSMutableArray *array = [NSMutableArray arrayWithCapacity:4];
    for (int i = 0; i < 4; i++) {
        [array addObject:[NSNumber numberWithInt:i]];
    }

    L(array);

    NSNumber *num = [array objectAtIndex:1];
    int n = [num intValue];
    NSLog(@"%d", n);

    NSString *str = [num stringValue];
    L(str)

    int cmp = 1;
    if ([num isEqualToNumber:@(cmp)]) {
        NSLog(@"num = %d", cmp);
    } else {
        NSLog(@"num != %d", cmp);
    }
}

DEFINE_DEMO(dot_syntax) {
    // https://youtu.be/wi_ZO_esm60?si=-D4BcD4hCTGfeOcA

    Rectangle *rect = [[Rectangle alloc] init];
    [rect setHeight:6];
    [rect setWidth:4];

    // eq. to: int h = [rect height];
    int h = rect.height;
    NSLog(@"%d", h);

    // eq. to: [rect setHeight:10];
    rect.height = 10;
    h = rect.height;
    NSLog(@"%d", h);

    // no eq. for: [rect setHeight:12 width:8]
}

DEFINE_DEMO(class_categories) {
    // https://youtu.be/vRAztwsFV6s?si=WTRaK9ckR2A-Uoo5
    NSArray *movies = @[
        @"The Way.mov",
        @"The Way.flv",
        @"The Way.mp4",
        @"The Way.wav",
    ];

    for (NSString *name in movies) {
        if ([name isAMovie]) {
            NSLog(@"%@ is a movie!", name);
        } else {
            NSLog(@"%@ is something else.", name);
        }
    }
}

DEFINE_DEMO(declared_properties) {
    // https://youtu.be/Y9RnkagvSbM?si=vGGzwzQE-N7q6D_Z
    Animal *animal = [[Animal alloc] init];

    [animal setAge:1];
    [animal setHeight:1];
    [animal setName:@"Lily, the Cat"];

    L([animal name]);
}

DEFINE_DEMO(ownership) {
    Computer *comp = [[Computer alloc] init];
    Chip *chip = [[Chip alloc] init]; // chip's rc = 1
    [comp setChip:chip];              // chip's rc = 2
    [chip release];                   // chip's rc = 0

    L([comp chip]);
}

void memory_autorelease_main(int argc, const char *argv[]) {
    NSAutoreleasePool *pool = [[NSAutoreleasePool alloc] init];

    Rectangle *rect_pooled = [Rectangle init];
    [rect_pooled setHeight:20 width:30];
    Rectangle *rect_refcounted = [[Rectangle alloc] initWithHeight:20 width:10];
    L(rect_pooled);
    L(rect_refcounted);

    Rectangle *rect_refcounted_pooled = [rect_refcounted autorelease];
    L(rect_refcounted_pooled);
    // [rect_refcounted release];
    [pool drain];
}

void memory_management_main(int argc, const char *argv[]) {
    Rectangle *rect = [[Rectangle alloc] init];
    [rect retain];
    L(rect);
    [rect release];
    L(rect);
    [rect release]; // This should dealloc. the rect because retain is 0.
}

void mutable_arrays_main(int argc, const char *argv[]) {
    NSMutableArray *ary = [NSMutableArray arrayWithCapacity:7];
    [ary addObject:@"Jesus"];
    [ary addObject:@"Mother"];
    [ary addObject:@"Sister"];
    [ary addObject:@"The World"];

    [ary insertObject:@"Father" atIndex:[ary indexOfObject:@"Mother"]];

    [ary replaceObjectAtIndex:[ary indexOfObject:@"The World"]
                   withObject:@"Friends"];

    // These two are equivalent in this effect.
    // [ary removeObjectAtIndex:[ary indexOfObject:@"Friends"]];
    // [ary removeLastObject]

    for (NSString *person in ary) {
        NSLog(@"%@", person);
    }
}

void mutable_string_main(int argc, const char *argv[]) {
    NSMutableString *str = [NSMutableString stringWithCapacity:30];

    [str appendString:@"The LORD God Saves!"];
    NSLog(@"%@", str);

    [str appendFormat:@"\nLove the LORD your God with all your %@, with all "
                      @"your %@, with all your %@, and with all your %@.",
                      @"heart", @"mind", @"soul", @"muchness"];

    // This is a container object, encoding for two intergers.
    NSRange range = [str rangeOfString:@"muchness"];
    [str deleteCharactersInRange:range];
    [str insertString:@"strength" atIndex:range.location];

    NSLog(@"%@", str);
}

void fast_enumeration_main(int argc, const char *argv[]) {
    NSArray *arr = [NSArray arrayWithObjects:@"Jesus", @"is", @"my", @"friend",
                                             @"and", @"savior!", nil];

    NSDictionary<NSString *, NSString *> *dict = @{
        @"Prophet Moses" : @"Goshen, Egypt",
        @"Prophet Joshua" : @"Goshen, Egypt",
        @"King David" : @"Bethlehem, Israel",
        @"King Solomon" : @"Jerusalem, Israel",
        @"Jesus Christ" : @"Bethlehem, Israel"
    };

    for (NSString *word in arr) {
        NSLog(@"%@", word);
    }

    for (NSString *key in dict) {
        NSLog(@"%@ was born in %@.", key, [dict objectForKey:key]);
    }
}

void rectangle_main(int argc, const char *argv[]) {
    @autoreleasepool {
        Rectangle *rect = [[Rectangle alloc] init];
        [rect setHeight:10 width:20];
        NSLog(@"%@", rect);

        [rect setHeight:20 width:40];
        NSLog(@"%@", rect);
    }
}

void arrays_main(int argc, const char *argv[]) {
    @autoreleasepool {
        int nums[10];
        for (int i = 0; i < 10; i++) {
            nums[i] = i;
        }

        NSArray<NSString *> *names =
            @[ @"John", @"Caleb", @"Adam S.", @"Taylor", @"Adam V." ];

        for (NSUInteger i = 0; i < names.count; i++) {
            NSLog(@"%@", names[i]);
        }
    }
}

void dictionaries_main(int argc, const char *argv[]) {
    @autoreleasepool {
        NSDictionary<NSString *, NSString *> *dict = @{
            @"Moses" : @"Goshen, Egypt",
            @"Joshua" : @"Goshen, Egypt",
            @"David" : @"Bethlehem",
            @"Solomon" : @"Jerusalem",
            @"Jesus" : @"Bethlehem"
        };

        NSLog(@"%@", dict[@"Moses"]);
        NSLog(@"%@", dict[@"David"]);
        NSLog(@"%@", dict[@"Jesus"]);
        NSLog(@"%@", dict[@"Future Jesus"]); // will log (null)

        // To insert into a mutable dictionary, create NSMutableDictionary
        // instead. NSMutableDictionary *mutable = dict.mutableCopy;
        // mutable[@"Joseph"] = @"Paddan Aram, Aram-Naharaim";
        // NSLog(@"%@", mutable[@"Joseph"]);
    }
}
