//
//  XiyouMobilePerson.m
//  1
//
//  Created by lifany on 2026/3/26.
//

#import "XiyouMobilePerson.h"

@implementation XiyouMobilePerson
- (void)setIOS:(int)ios {
    if (ios % 2 == 1) {
        iOS = ios + 1;
    } else {
        iOS = ios - 1;
    }
}
- (void)setWeb:(int)web {
    self->web = web;
}
- (void)setAndroid:(NSString *)android {
    self->android = [android copy];
}
- (void)setServer:(NSString *)server {
    self->server = [server copy];
}
- (int)iOS {
    return iOS;
}
- (int)web {
    return web;
}
- (NSString *)android {
    return android;
}
- (NSString *)server {
    return server;
}
- (void)calculate {
    NSLog(@"iOS + web = %ld", (long)(iOS + web));
}
- (instancetype)initWithInfo:(int)ios web:(int)web android:(NSString *)android server:(NSString *)server {
    self = [super init];
    if (self) {
        self.iOS = ios;
        self.web = web;
        self.android = [android copy];
        self.server = [server copy];
    }
    return self;
}
- (instancetype)initWithName:(NSString *)name {
    self = [super init];
    if (self) {
        self.name = [name copy];
    }
    return self;
}
@end
