#import "SceneDelegate.h"
#import "ios_uikit_bridge.h"
#import "utils.h"

extern UIWindow *mainWindow;

static UIColor *futuristicAccent(void) {
    return [UIColor colorWithRed:0.0 green:0.88 blue:0.76 alpha:1.0];
}

static void applyFuturisticTheme(void) {
    UIColor *accent = futuristicAccent();

    UINavigationBarAppearance *nav = [[UINavigationBarAppearance alloc] init];
    [nav configureWithTransparentBackground];
    nav.backgroundEffect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialDark];
    nav.backgroundColor = [UIColor colorWithWhite:0.04 alpha:0.55];
    nav.titleTextAttributes = @{NSForegroundColorAttributeName: UIColor.whiteColor};
    nav.largeTitleTextAttributes = @{NSForegroundColorAttributeName: UIColor.whiteColor};
    nav.shadowColor = [UIColor colorWithWhite:1.0 alpha:0.10];
    UINavigationBar *navBar = [UINavigationBar appearance];
    navBar.standardAppearance = nav;
    navBar.scrollEdgeAppearance = nav;
    navBar.compactAppearance = nav;
    navBar.tintColor = accent;

    UIToolbarAppearance *bar = [[UIToolbarAppearance alloc] init];
    [bar configureWithTransparentBackground];
    bar.backgroundEffect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialDark];
    bar.backgroundColor = [UIColor colorWithWhite:0.04 alpha:0.55];
    bar.shadowColor = [UIColor colorWithWhite:1.0 alpha:0.10];
    UIToolbar *toolbar = [UIToolbar appearance];
    toolbar.standardAppearance = bar;
    toolbar.scrollEdgeAppearance = bar;
    toolbar.compactAppearance = bar;
    toolbar.tintColor = accent;

    [UITableView appearance].backgroundColor = [UIColor colorWithWhite:0.03 alpha:1.0];
    [UITableViewCell appearance].backgroundColor = [UIColor colorWithWhite:0.10 alpha:0.72];
    [UISwitch appearance].onTintColor = accent;
    [UISlider appearance].tintColor = accent;
    if (@available(iOS 13.0, *)) {
        [UISegmentedControl appearance].selectedSegmentTintColor = accent;
    }
}

@interface SceneDelegate ()

@end

@implementation SceneDelegate


- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    UIWindowScene *windowScene = (UIWindowScene *)scene;
    self.window = [[UIWindow alloc] initWithWindowScene:windowScene];
    self.window.frame = windowScene.coordinateSpace.bounds;
    mainWindow = self.window;
    self.window.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    self.window.backgroundColor = UIColor.blackColor;
    applyFuturisticTheme();
    launchInitialViewController(self.window);
    [self.window makeKeyAndVisible];
}


- (void)sceneDidDisconnect:(UIScene *)scene {
    // Called as the scene is being released by the system.
    // This occurs shortly after the scene enters the background, or when its session is discarded.
    // Release any resources associated with this scene that can be re-created the next time the scene connects.
    // The scene may re-connect later, as its session was not neccessarily discarded (see `application:didDiscardSceneSessions` instead).
}


- (void)sceneDidBecomeActive:(UIScene *)scene {
    // Called when the scene has moved from an inactive state to an active state.
    // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
}


- (void)sceneWillResignActive:(UIScene *)scene {
    // Called when the scene will move from an active state to an inactive state.
    // This may occur due to temporary interruptions (ex. an incoming phone call).
}


- (void)sceneWillEnterForeground:(UIScene *)scene {
    // Called as the scene transitions from the background to the foreground.
    // Use this method to undo the changes made on entering the background.
}


- (void)sceneDidEnterBackground:(UIScene *)scene {
    // Called as the scene transitions from the foreground to the background.
    // Use this method to save data, release shared resources, and store enough scene-specific state information
    // to restore the scene back to its current state.
    CallbackBridge_pauseGameIfNeed();
}

@end
