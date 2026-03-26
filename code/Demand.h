//
//  Demand.h
//  1
//
//  Created by lifany on 2026/3/26.
//
#import <Foundation/Foundation.h>
@protocol Demand

@required
- (void)calculate;
@optional
- (void)unnecessary;

@end
