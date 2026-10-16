TARGET := iphone:clang:16.5:15.6
ARCHS = arm64
THEOS_PACKAGE_SCHEME ?= rootless
INSTALL_TARGET_PROCESSES = ClientMobile

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = MorganStanFree
MorganStanFree_FILES = Tweak.x
MorganStanFree_CFLAGS = -fobjc-arc
MorganStanFree_FRAMEWORKS = WebKit

include $(THEOS_MAKE_PATH)/tweak.mk
