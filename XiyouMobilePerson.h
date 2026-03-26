//
//  XiyouMobilePerson.h
//  1
//
//  Created by lifany on 2026/3/26.
//

#import "Person.h"
#import "Demand.h"
NS_ASSUME_NONNULL_BEGIN

@interface XiyouMobilePerson : Person <Demand> {
    @protected
    int iOS;
    int web;
    NSString *android;
    NSString *server;
}
- (void)setIOS:(int)ios;
- (void)setWeb:(int)web;
- (void)setAndroid:(NSString *)android;
- (void)setServer:(NSString *)server;
- (int)iOS;
- (int)web;
- (NSString *)android;
- (NSString *)server;
- (instancetype)initWithInfo:(int)ios web:(int)web android:(NSString *)android server:(NSString *)server;
- (instancetype)initWithName:(NSString *)name;
@end

NS_ASSUME_NONNULL_END
