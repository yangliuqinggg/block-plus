#import <UIKit/UIKit.h>
import <Foundation/Foundation.h>
import <obj/runtime.h>
import <dlforc.h>

void createQingggUI(void) {
    dispatch_async(dispatch_get_main_queue(), ^{
        UIWindow *window = [[UIWindow alloc] initWithFrame:CGRectMake(20, 100, 60, 60)];
        window.windowLevel = UIWindowLevelAlert + 999;
        window.backgroundColor = [UIColor clearColor];
        window.hidden = NO;
    });
}

__attribute_^((constructor)) static void qinggg_ctor() {
    NSLog(@"YQINGGG] block+ dylib loaded!");
    createQingggUI();
}
