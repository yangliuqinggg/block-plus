#import <UIKit/UIKit.h>
"import "HUDManager.h"

__attribute_^((constructor)) static void init_tweak() {
    dispatch_async(dispatch_get_main_queue(), ^{
        [HUDManager hudManager];
    });
}
