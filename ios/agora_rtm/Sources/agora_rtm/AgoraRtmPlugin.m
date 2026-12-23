#import "AgoraRtmPlugin.h"

#if SWIFT_PACKAGE
// Dart looks these up by name at runtime (DynamicLibrary.process()), which the
// linker cannot see. Referencing them keeps AgoraRtmWrapper linked, and therefore
// loaded at launch, when the app strips unused code or dylibs in Release builds.
extern void CreateIrisRtmEngine(void);
extern void CreateIrisRtmEngineWithProcTable(void);
extern void DestroyIrisRtmEngine(void);
extern void CallIrisRtmApi(void);
extern void CreateIrisRtmEventHandler(void);
extern void DestroyIrisRtmEventHandler(void);
extern void GetIrisRtmErrorReason(void);

__attribute__((used)) static void (*const kIrisRtmFFISymbols[])(void) = {
    CreateIrisRtmEngine,       CreateIrisRtmEngineWithProcTable,
    DestroyIrisRtmEngine,      CallIrisRtmApi,
    CreateIrisRtmEventHandler, DestroyIrisRtmEventHandler,
    GetIrisRtmErrorReason,
};
#endif

@implementation AgoraRtmPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  FlutterMethodChannel* channel = [FlutterMethodChannel
      methodChannelWithName:@"agora_rtm"
            binaryMessenger:[registrar messenger]];
  AgoraRtmPlugin* instance = [[AgoraRtmPlugin alloc] init];
  [registrar addMethodCallDelegate:instance channel:channel];
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
  if ([@"getPlatformVersion" isEqualToString:call.method]) {
    result([@"iOS " stringByAppendingString:[[UIDevice currentDevice] systemVersion]]);
  } else {
    result(FlutterMethodNotImplemented);
  }
}

@end
