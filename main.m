#import <UIKit/UIKit.h>

@interface AppDelegate : UIResponder <UIApplicationDelegate>
@property (strong, nonatomic) UIWindow *window;
@end

@implementation AppDelegate
- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];
    UIViewController *vc = [UIViewController new];
    vc.view.backgroundColor = [UIColor colorWithRed:0.11 green:0.11 blue:0.12 alpha:1.0];
    
    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(20, 180, vc.view.bounds.size.width - 40, 60)];
    title.text = @"Hello from Cloud iPhone";
    title.textColor = [UIColor whiteColor];
    title.font = [UIFont boldSystemFontOfSize:28];
    title.textAlignment = NSTextAlignmentCenter;
    [vc.view addSubview:title];
    
    UILabel *sub = [[UILabel alloc] initWithFrame:CGRectMake(20, 250, vc.view.bounds.size.width - 40, 40)];
    sub.text = @"Running real iOS Simulator binary";
    sub.textColor = [UIColor lightGrayColor];
    sub.font = [UIFont systemFontOfSize:16];
    sub.textAlignment = NSTextAlignmentCenter;
    [vc.view addSubview:sub];
    
    self.window.rootViewController = vc;
    [self.window makeKeyAndVisible];
    return YES;
}
@end

int main(int argc, char * argv[]) {
    @autoreleasepool {
        return UIApplicationMain(argc, argv, nil, NSStringFromClass([AppDelegate class]));
    }
}
