//
//  Computer.h
//  ObjectsDemo.objc
//
//  Created by John Chandara on 2/18/26.
//

#import <Foundation/Foundation.h>
#import "Chip.h"

NS_ASSUME_NONNULL_BEGIN

@interface Computer : NSObject {
    Chip *chip;
}

- (void)setChip:(Chip *)newChip;

- (Chip *)chip;


@end

NS_ASSUME_NONNULL_END
