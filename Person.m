//
//  Person.m
//  1
//
//  Created by lifany on 2026/3/26.
//

#import "Person.h"

@implementation Person

- (instancetype)init {
    self = [super init];
    if (self) {
        _name = @"李华";
        _age = 17;
    }
    return self;
}
- (NSString *)description {
    return [NSString stringWithFormat:@"name: %@ age: %ld", self.name, (long)self.age];
}
- (id)copyWithZone:(NSZone *)zone {
    Person *perCopy = [[Person alloc] init];
    perCopy.name = self.name;
    perCopy.age = self.age;
    return perCopy;
}
- (NSUInteger)hash {
    return self.name.hash;
}
@end
