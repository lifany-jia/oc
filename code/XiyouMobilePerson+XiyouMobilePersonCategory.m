//
//  XiyouMobilePerson+XiyouMobilePersonCategory.m
//  1
//
//  Created by lifany on 2026/3/26.
//

#import "XiyouMobilePerson+XiyouMobilePersonCategory.h"
@implementation XiyouMobilePerson (XiyouMobilePersonCategory)

- (NSDictionary *)personToDic {
//    NSDictionary *dict = [NSDictionary dictionaryWithObjectsAndKeys: @"iOS", [NSString stringWithFormat:@"%ld", (long)iOS],  @"web", [NSString stringWithFormat:@"%ld", (long)web],  @"android", android, @"server", server, nil];
    NSMutableDictionary *dict = [NSMutableDictionary dictionary];
    [dict setObject:[NSString stringWithFormat:@"%ld", (long)iOS] forKey:@"iOS"];
    [dict setObject:[NSString stringWithFormat:@"%ld", (long)web] forKey:@"web"];
    [dict setObject:[NSString stringWithFormat:@"%@", android] forKey:@"android"];
    [dict setObject:[NSString stringWithFormat:@"%@", server] forKey:@"server"];
    
    NSDictionary *dict1 = [NSDictionary dictionaryWithDictionary:dict];
    return dict1;
}

@end
