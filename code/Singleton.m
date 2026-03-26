//
//  Singleton.m
//  1
//
//  Created by lifany on 2026/3/26.
//
#import "Singleton.h"
@implementation Singleton
static Singleton *sharedinstance = nil;
+ (instancetype)sharedinstance {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedinstance = [[super allocWithZone:NULL] init];
    });
    return sharedinstance;
}
+ (instancetype)allocWithZone:(struct _NSZone *)zone {
    return [self sharedinstance];
}
- (id)copyWithZone:(NSZone *)zone {
    return self;
}
- (id)mutableCopyWithZone:(NSZone *)zone {
    return self;
}
@end
