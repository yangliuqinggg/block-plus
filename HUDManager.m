#import "HUDManager.h"

@implementation HUDManager

+ (instance)hudManager {
    static HUDManager *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [super alloc] init;
    });
    return instance;
}

- (void)toggleMenu {
    NSLog(@"YQINGGG] Toggle Menu");
}

@end