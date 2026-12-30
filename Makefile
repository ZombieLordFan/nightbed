ARCHS = arm64e
TARGET = iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME = rootless
THEOS_PACKAGE_ARCH = iphoneos-arm64

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = ModernWallpaperPrefs
ModernWallpaperPrefs_FILES = PreferenceBundle/MWPRootListController.m
ModernWallpaperPrefs_FRAMEWORKS = UIKit Foundation
ModernWallpaperPrefs_PRIVATE_FRAMEWORKS = Preferences
ModernWallpaperPrefs_CFLAGS = -fobjc-arc
ModernWallpaperPrefs_RESOURCE_FILES = PreferenceBundle/Info.plist
ModernWallpaperPrefs_INSTALL_PATH = /Library/PreferenceBundles

include $(THEOS_MAKE_PATH)/bundle.mk
