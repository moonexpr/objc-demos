//
//  main.m
//  ObjectsDemo.objc
//
//  Created by John Chandara on 2/13/26.
//

#import "Rectangle.h"
#import <Foundation/Foundation.h>

// Declare these symbols so main knows what we're talking about!
void fastenum_main(int argc, const char *argv[]);
void rectangle_main(int argc, const char *argv[]);
void array_main(int argc, const char *argv[]);
void dictionary_main(int argc, const char *argv[]);
void mutstring_main(int argc, const char *argv[]);
void mutarray_main(int argc, const char *argv[]);

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        // Call one of the demo entry points to exercise the code
        // fastenum_main(argc, argv);
        // rectangle_main(argc, argv);
        // array_main(argc, argv);
        // dictionary_main(argc, argv);
        // mutstring_main(argc, argv);
        // mutarray_main(argc, argv);
    }
    return EXIT_SUCCESS;
}

void mutarray_main(int argc, const char *argv[]) {
    NSMutableArray *ary = [NSMutableArray arrayWithCapacity:7];
    [ary addObject:@"Jesus"];
    [ary addObject:@"Mother"];
    [ary addObject:@"Sister"];
    [ary addObject:@"The World"];
    
    [ary insertObject:@"Father" atIndex:[ary indexOfObject:@"Mother"]];
    
    [ary replaceObjectAtIndex:[ary indexOfObject:@"The World"] withObject:@"Friends"];
    
    // These two are equivalent in this effect.
    // [ary removeObjectAtIndex:[ary indexOfObject:@"Friends"]];
    // [ary removeLastObject]

    for (NSString *person in ary) {
        NSLog(@"%@", person);
    }
    
}
    
void mutstring_main(int argc, const char *argv[]) {
    NSMutableString *str = [NSMutableString stringWithCapacity:30];
    
    [str appendString:@"The LORD God Saves!"];
    NSLog(@"%@", str);
    
    [str appendFormat:@"\nLove the LORD your God with all your %@, with all your %@, with all your %@, and with all your %@.", @"heart", @"mind", @"soul", @"muchness"];
    
    // This is a container object, encoding for two intergers.
    NSRange range = [str rangeOfString:@"muchness"];
    [str deleteCharactersInRange:range];
    [str insertString:@"strength" atIndex:range.location];
    
    NSLog(@"%@", str);
}
    

void fastenum_main(int argc, const char *argv[]) {
    NSArray *arr = [NSArray
        arrayWithObjects:@"Jesus", @"is", @"my", @"friend", @"and", @"savior!", nil
    ];
    
    NSDictionary<NSString *, NSString *> *dict = @{
        @"Prophet Moses": @"Goshen, Egypt",
        @"Prophet Joshua": @"Goshen, Egypt",
        @"King David": @"Bethlehem, Israel",
        @"King Solomon": @"Jerusalem, Israel",
        @"Jesus Christ": @"Bethlehem, Israel"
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

void array_main(int argc, const char *argv[]) {
    @autoreleasepool {
        int nums[10];
        for (int i = 0; i < 10; i++) {
            nums[i] = i;
        }

        NSArray<NSString *> *names = @[@"John", @"Caleb", @"Adam S.", @"Taylor", @"Adam V."];

        for (NSUInteger i = 0; i < names.count; i++) {
            NSLog(@"%@", names[i]);
        }
    }
}

void dictionary_main(int argc, const char *argv[]) {
    @autoreleasepool {
        NSDictionary<NSString *, NSString *> *dict = @{
            @"Moses": @"Goshen, Egypt",
            @"Joshua": @"Goshen, Egypt",
            @"David": @"Bethlehem",
            @"Solomon": @"Jerusalem",
            @"Jesus": @"Bethlehem"
        };

        NSLog(@"%@", dict[@"Moses"]);
        NSLog(@"%@", dict[@"David"]);
        NSLog(@"%@", dict[@"Jesus"]);
        NSLog(@"%@", dict[@"Future Jesus"]); // will log (null)

        // To insert into a mutable dictionary, create NSMutableDictionary instead.
        // NSMutableDictionary *mutable = dict.mutableCopy;
        // mutable[@"Joseph"] = @"Paddan Aram, Aram-Naharaim";
        // NSLog(@"%@", mutable[@"Joseph"]);
    }
}
