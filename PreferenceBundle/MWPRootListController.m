#import <Preferences/PSListController.h>
#import <Preferences/PSSpecifier.h>
#import <UIKit/UIKit.h>

static NSString * const MWDomain = @"com.ngntd.modernwallpaper.settings";
static NSString * const MWChangedNotification = @"com.ngntd.modernwallpaper.settings/changed";

@interface MWPRootListController : PSListController
@end

@implementation MWPRootListController

- (NSArray *)specifiers {
    if (!_specifiers) {
        NSMutableArray *items = [NSMutableArray array];

        PSSpecifier *root = [PSSpecifier groupSpecifierWithName:@"ModernWallpaper"];
        [root setProperty:@"Advanced controls for ModernWallpaper. Clock changes apply live without a respring." forKey:@"footerText"];
        [items addObject:root];

        PSSpecifier *beta = [PSSpecifier preferenceSpecifierNamed:@"Enable iOS 16 Notification Center (Beta)"
            target:self set:@selector(setPreferenceValue:specifier:) get:@selector(readPreferenceValue:)
            detail:nil cell:PSSwitchCell edit:nil];
        [beta setProperty:@"NotificationCenterIOS16Enabled" forKey:@"key"];
        [beta setProperty:MWDomain forKey:@"defaults"];
        [beta setProperty:@NO forKey:@"default"];
        [items addObject:beta];

        PSSpecifier *clock = [PSSpecifier groupSpecifierWithName:@"Advanced Clock"];
        [clock setProperty:@"The two sliders below update the clock live without a respring." forKey:@"footerText"];
        [items addObject:clock];

        PSSpecifier *width = [PSSpecifier preferenceSpecifierNamed:@"Clock Width"
            target:self set:@selector(setPreferenceValue:specifier:) get:@selector(readPreferenceValue:)
            detail:nil cell:PSSliderCell edit:nil];
        [width setProperty:@"ClockWidthScale" forKey:@"key"];
        [width setProperty:MWDomain forKey:@"defaults"];
        [width setProperty:@1.0 forKey:@"default"];
        [width setProperty:@0.7 forKey:@"min"];
        [width setProperty:@1.5 forKey:@"max"];
        [width setProperty:@YES forKey:@"showValue"];
        [items addObject:width];

        PSSpecifier *gap = [PSSpecifier preferenceSpecifierNamed:@"Colon Dot Spacing"
            target:self set:@selector(setPreferenceValue:specifier:) get:@selector(readPreferenceValue:)
            detail:nil cell:PSSliderCell edit:nil];
        [gap setProperty:@"ClockColonGapMultiplier" forKey:@"key"];
        [gap setProperty:MWDomain forKey:@"defaults"];
        [gap setProperty:@1.0 forKey:@"default"];
        [gap setProperty:@0.0 forKey:@"min"];
        [gap setProperty:@3.0 forKey:@"max"];
        [gap setProperty:@YES forKey:@"showValue"];
        [items addObject:gap];

        PSSpecifier *reset = [PSSpecifier preferenceSpecifierNamed:@"Reset Advanced Clock"
            target:self set:nil get:nil detail:nil cell:PSButtonCell edit:nil];
        [reset setButtonAction:@selector(resetClockSettings)];
        [items addObject:reset];

        PSSpecifier *wallpapers = [PSSpecifier groupSpecifierWithName:@"Wallpaper"];
        [wallpapers setProperty:@"Wallpaper management remains handled by the original ModernWallpaper tweak." forKey:@"footerText"];
        [items addObject:wallpapers];

        PSSpecifier *about = [PSSpecifier groupSpecifierWithName:@"About"];
        [about setProperty:@"Replacement preferences interface. Original wallpaper engine is not modified." forKey:@"footerText"];
        [items addObject:about];

        _specifiers = [items copy];
    }
    return _specifiers;
}

- (id)readPreferenceValue:(PSSpecifier *)specifier {
    NSString *key = [specifier propertyForKey:@"key"];
    NSString *domain = [specifier propertyForKey:@"defaults"] ?: MWDomain;
    id value = [[NSUserDefaults standardUserDefaults] persistentDomainForName:domain][key];
    return value ?: [specifier propertyForKey:@"default"];
}

- (void)setPreferenceValue:(id)value specifier:(PSSpecifier *)specifier {
    NSString *key = [specifier propertyForKey:@"key"];
    NSString *domain = [specifier propertyForKey:@"defaults"] ?: MWDomain;
    NSMutableDictionary *prefs = [[[NSUserDefaults standardUserDefaults] persistentDomainForName:domain] mutableCopy] ?: [NSMutableDictionary dictionary];
    if (key && value) prefs[key] = value;
    [[NSUserDefaults standardUserDefaults] setPersistentDomain:prefs forName:domain];
    CFNotificationCenterPostNotification(CFNotificationCenterGetDarwinNotifyCenter(), (__bridge CFStringRef)MWChangedNotification, NULL, NULL, YES);
}

- (void)resetClockSettings {
    NSMutableDictionary *prefs = [[[NSUserDefaults standardUserDefaults] persistentDomainForName:MWDomain] mutableCopy] ?: [NSMutableDictionary dictionary];
    [prefs removeObjectForKey:@"ClockWidthScale"];
    [prefs removeObjectForKey:@"ClockColonGapMultiplier"];
    [[NSUserDefaults standardUserDefaults] setPersistentDomain:prefs forName:MWDomain];
    [self reloadSpecifiers];
    CFNotificationCenterPostNotification(CFNotificationCenterGetDarwinNotifyCenter(), (__bridge CFStringRef)MWChangedNotification, NULL, NULL, YES);
}

@end
