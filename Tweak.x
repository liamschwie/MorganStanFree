#import <WebKit/WebKit.h>

static NSString *const kVersionOverrideJS =
    @"(function(){"
    "'use strict';"
    "var F='99.99.99';"
    "var factory=window.GlobalsFactory;"
    "function override(v){"
        "if(v&&typeof v==='object'){"
            "try{Object.defineProperty(v,'version',{"
                "get:function(){return F;},"
                "set:function(){},"
                "enumerable:true,configurable:false"
            "});}catch(e){}"
        "}"
        "return v;"
    "}"
    "factory=override(factory);"
    "try{Object.defineProperty(window,'GlobalsFactory',{"
        "get:function(){return factory;},"
        "set:function(v){factory=override(v);},"
        "configurable:true,enumerable:true"
    "});}catch(e){}"
    "})();";

%hook WKWebView

- (instancetype)initWithFrame:(CGRect)frame configuration:(WKWebViewConfiguration *)configuration {
    // Register before WKWebView copies its configuration and index.html assigns GlobalsFactory.
    WKUserContentController *controller = configuration.userContentController;
    for (WKUserScript *script in controller.userScripts) {
        if ([script.source isEqualToString:kVersionOverrideJS]) {
            return %orig(frame, configuration);
        }
    }
    [controller addUserScript:[[WKUserScript alloc]
        initWithSource:kVersionOverrideJS
        injectionTime:WKUserScriptInjectionTimeAtDocumentStart
        forMainFrameOnly:YES]];
    return %orig(frame, configuration);
}

%end
