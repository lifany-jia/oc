//
//  main.m
//  1
//
//  Created by lifany on 2026/3/26.
//

#import <Foundation/Foundation.h>
#import "Person.h"
#import "Model.h"
#import "XiyouMobilePerson.h"
#import "XiyouMobilePerson+XiyouMobilePersonCategory.h"
int main(int argc, const char * argv[]) {
    @autoreleasepool {
        XiyouMobilePerson *person = [[XiyouMobilePerson alloc] init];
        person.iOS = 1;
        person.web = 0;
        person.android = @"and";
        person.server = @"ser";
        NSDictionary *dict = [person personToDic];
        NSLog(@"%@", dict);
        Model *model = [[Model alloc] init];
        model.xiyouMobileArray = [NSMutableArray array];
        model.xiyouMobileDictionary = [NSMutableDictionary dictionary];
        [model.xiyouMobileArray addObject:[[XiyouMobilePerson alloc] initWithInfo:4 web:5 android:@"hello" server:@"server"]];
        [model.xiyouMobileArray addObject:[[XiyouMobilePerson alloc] initWithInfo:6 web:45 android:@"person" server:@"xiyou"]];
        [model.xiyouMobileArray addObject:[[XiyouMobilePerson alloc] initWithInfo:35 web:3 android:@"model" server:@"mobile"]];
        [model.xiyouMobileArray addObject:[[XiyouMobilePerson alloc] initWithInfo:22 web:7 android:@"single" server:@"server"]];
        [model.xiyouMobileArray addObject:[[XiyouMobilePerson alloc] initWithInfo:55 web:62 android:@"main" server:@"demand"]];
        [model.xiyouMobileArray sortUsingComparator:^NSComparisonResult(id obj1, id obj2) {
            if ([obj1 iOS] > [obj2 iOS]) {
                return NSOrderedAscending;
            } else if ([obj1 iOS] < [obj2 iOS]) {
                return NSOrderedDescending;
            } else {
                return NSOrderedSame;
            }
        }];
        XiyouMobilePerson *maxPerson = [model.xiyouMobileArray objectAtIndex:0];
        NSLog(@"maxPerson: iOS = %ld, web = %ld, android = %@, server = %@", (long)maxPerson.iOS, (long)maxPerson.web, maxPerson.android, maxPerson.server);
        [model.xiyouMobileArray removeObjectsInRange:NSMakeRange(2, 3)];
        
        [model.xiyouMobileDictionary setObject:[[XiyouMobilePerson alloc] initWithName:@"吴桐"] forKey:@"iOS"];
        [model.xiyouMobileDictionary setObject:[[XiyouMobilePerson alloc] initWithName:@"乌萨奇"] forKey:@"Android"];
        [model.xiyouMobileDictionary setObject:[[XiyouMobilePerson alloc] initWithName:@"奶龙"] forKey:@"Server"];
        NSLog(@"iOS: %@", [model.xiyouMobileDictionary[@"iOS"] name]);
        
        int cInt = 5;
        float cFloat = 3.77f;
        NSNumber *ocInt = @(cInt);
        NSNumber *ocInt3 = @(cFloat);
        NSNumber *ocInt1 = @(35);
        NSNumber *ocInt2 = [NSNumber numberWithInt:45];
        int backInt = [ocInt intValue];
        float backFloat = [ocInt3 floatValue];
        
        NSString *ocString = @"hello ggg";
        const char *cString = [ocString UTF8String];
        NSString *backString = [NSString stringWithUTF8String:cString];
        
        CGPoint point = CGPointMake(10, 20);
        NSValue *pointValue = [NSValue valueWithPoint:point];
        typedef struct {
            int id;
            double score;
        } MyStudent;
        MyStudent stu = {101, 87.3};
        NSValue *stuValue = [NSValue valueWithBytes:&stu objCType:@encode(MyStudent)];
        
        Person *newPerson = [[Person alloc] init];
        newPerson.name = @"李华";
        newPerson.age = 14;
        Person *person2 = [newPerson copy];
        NSSet *set = [NSSet setWithObjects:newPerson, person2, nil];
        NSLog(@"%@", set);
        
    }
    return EXIT_SUCCESS;
}
