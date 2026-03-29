//
//  Person.h
//  1
//
//  Created by lifany on 2026/3/26.
//

#import <Foundation/Foundation.h>
@interface Person : NSObject <NSCopying>

@property (nonatomic, copy)NSString *name;
@property (nonatomic, assign)NSInteger age;

@end
