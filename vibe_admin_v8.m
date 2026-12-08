/*  VibeAdmin.dylib v5 — полноценная админ-панель VibeGram в стиле iOS (UITableView InsetGrouped)
 *
 *  Чистый Objective-C без iOS SDK: интерфейсы объявлены вручную, связывание
 *  отложенное. Все внешние символы — реальные системные.
 *
 *  Доступ: только аккаунт 8305280978 (проверка папок, metadata и NSUserDefaults).
 *  Вход: нативная карточка «Админ-панель VibeGram ›» в Настройках,
 *        а также 2 пальца × 3 тапа / 3 пальца + долгое нажатие.
 *
 *  Галочки/бейджи (k = 1..7):
 *    1 = ✅ Verified (синяя галочка)
 *    2 = ⭐ Premium (золотая звезда)
 *    3 = 🤖 Bot Verified (зелёная галочка)
 *    4 = ⚠️ SCAM (красная плашка)
 *    5 = 🚫 FAKE (оранжевая плашка)
 *    6 = 💎 VibeGram Dev / TON (кристалл)
 *    7 = 👑 VIP / Owner (корона)
 */

#pragma clang diagnostic ignored "-Wincompatible-library-redeclaration"
#pragma clang diagnostic ignored "-Wunused-function"
#pragma clang diagnostic ignored "-Wunused-variable"
#pragma clang diagnostic ignored "-Wobjc-property-no-attribute"
#pragma clang diagnostic ignored "-Wnullability-completeness"
#pragma clang diagnostic ignored "-Wvarargs"

// ------------------------------------------------------------------ типы
typedef signed char   VGBOOL;
typedef unsigned long VGULong;
typedef double        VGCGFloat;
struct VGPoint  { VGCGFloat x, y; };                    typedef struct VGPoint  VGPoint;
struct VGSize   { VGCGFloat width, height; };           typedef struct VGSize   VGSize;
struct VGRect   { VGPoint origin; VGSize size; };       typedef struct VGRect   VGRect;
struct VGInsets { VGCGFloat top, left, bottom, right; }; typedef struct VGInsets VGInsets;
struct VGIndexPath { long section, row; }; /* не используется напрямую, используем NSIndexPath */
typedef void* VGCGColorRef; typedef void* VGCGPathRef; typedef void* VGCGContextRef;
typedef void* VGMethod; typedef void* VGIMP; typedef void* VGQueue; typedef Class VGClass;
#define VGYES ((VGBOOL)1)
#define VGNO  ((VGBOOL)0)
#define VG_PI 3.14159265358979323846
#define VG_MAINQ ((VGQueue)&_dispatch_main_q)
#ifndef NULL
#define NULL ((void*)0)
#endif
#define nil ((id)0)
extern char* strstr(const char*, const char*);
extern void* memmem(const void*, unsigned long, const void*, unsigned long);

static VGRect VGRectMake(VGCGFloat x, VGCGFloat y, VGCGFloat w, VGCGFloat h) { VGRect r; r.origin.x = x; r.origin.y = y; r.size.width = w; r.size.height = h; return r; }
static VGSize VGCGSizeMake(VGCGFloat w, VGCGFloat h) { VGSize s; s.width = w; s.height = h; return s; }
static VGPoint VGCGPointMake(VGCGFloat x, VGCGFloat y) { VGPoint p; p.x = x; p.y = y; return p; }
static VGCGFloat VGClamp(VGCGFloat v, VGCGFloat lo, VGCGFloat hi) { return v < lo ? lo : (v > hi ? hi : v); }
static VGCGFloat VGAbs(VGCGFloat v) { return v < 0 ? -v : v; }

// --------------------------------------------------------- системные символы
extern void* objc_msgSend(void*, void*, ...);
extern Class objc_getClass(const char*);
extern Class object_getClass(id);
extern const char* class_getName(Class);
extern id objc_getAssociatedObject(id, const void*);
extern void objc_setAssociatedObject(id, const void*, id, unsigned long);
extern VGBOOL class_addMethod(Class, SEL, void*, const char*);
extern VGMethod class_getInstanceMethod(Class, SEL);
extern void* method_getImplementation(VGMethod);
extern void method_setImplementation(VGMethod, void*);
extern Class class_getSuperclass(Class);
extern Class objc_allocateClassPair(Class, const char*, unsigned long);
extern void objc_registerClassPair(Class);
extern SEL sel_registerName(const char*);

extern void* _dispatch_main_q;
extern void dispatch_async(VGQueue, void(^blk)(void));
extern void dispatch_after(unsigned long long, VGQueue, void(^blk)(void));
extern unsigned long long dispatch_time(unsigned long long, long long);
#define VG_AFTER(s, blk) dispatch_after(dispatch_time(0ULL, (long long)((s) * 1000000000.0)), VG_MAINQ, blk)

extern void NSLog(id, ...);
extern id NSHomeDirectory(void);
extern id NSFontAttributeName;
extern id NSForegroundColorAttributeName;

extern VGCGPathRef CGPathCreateMutable(void);
extern void CGPathMoveToPoint(VGCGPathRef, void*, VGCGFloat, VGCGFloat);
extern void CGPathAddLineToPoint(VGCGPathRef, void*, VGCGFloat, VGCGFloat);
extern void CGPathAddArc(VGCGPathRef, void*, VGCGFloat, VGCGFloat, VGCGFloat, VGCGFloat, VGCGFloat, VGBOOL);
extern void CGPathCloseSubpath(VGCGPathRef);
extern void CGPathRelease(VGCGPathRef);
extern void CGContextFillRect(VGCGContextRef, VGRect);
extern void CGContextAddPath(VGCGContextRef, VGCGPathRef);
extern void CGContextFillPath(VGCGContextRef);
extern void CGContextStrokePath(VGCGContextRef);
extern void CGContextSetFillColorWithColor(VGCGContextRef, VGCGColorRef);
extern void CGContextSetStrokeColorWithColor(VGCGContextRef, VGCGColorRef);
extern void CGContextSetLineWidth(VGCGContextRef, VGCGFloat);
extern VGCGContextRef UIGraphicsGetCurrentContext(void);
extern void UIGraphicsBeginImageContextWithOptions(VGSize, VGBOOL, VGCGFloat);
extern id UIGraphicsGetImageFromCurrentImageContext(void);
extern void UIGraphicsEndImageContext(void);

#define SEL_(n) sel_registerName(n)

// ------------------------------------------------------------------ Foundation
@interface NSObject
+(id)alloc; +(id)new; -(id)init;
+(Class)class;
+(VGBOOL)isKindOfClass:(Class)cls; -(VGBOOL)isKindOfClass:(Class)cls;
-(VGBOOL)respondsToSelector:(SEL)sel; +(VGBOOL)respondsToSelector:(SEL)sel;
-(void)setValue:(id)v forKey:(id)k;
-(id)valueForKey:(id)k;
-(void)setValue:(id)v forKeyPath:(id)kp;
@end

@protocol VGFastEnum
-(unsigned long)countByEnumeratingWithState:(void*)state objects:(id*)buf count:(unsigned long)len;
@end

@class NSString;
@interface NSData : NSObject
+(id)dataWithContentsOfFile:(NSString*)path;
-(unsigned long)length;
-(const void*)bytes;
-(NSString*)base64EncodedStringWithOptions:(unsigned long)options;
@end

@interface NSString : NSObject <VGFastEnum>
+(id)stringWithUTF8String:(const char*)c;
+(id)stringWithFormat:(id)fmt, ...;
-(id)initWithData:(NSData*)data encoding:(unsigned long)encoding;
-(NSData*)dataUsingEncoding:(unsigned long)encoding;
-(VGBOOL)isEqualToString:(NSString*)s;
-(long)caseInsensitiveCompare:(NSString*)s;
-(VGBOOL)hasPrefix:(NSString*)p;
-(NSString*)stringByTrimmingCharactersInSet:(id)set;
-(NSString*)stringByAppendingPathComponent:(NSString*)p;
-(NSString*)stringByAppendingString:(NSString*)s;
-(NSString*)lowercaseString;
-(unsigned long)length;
-(VGSize)sizeWithAttributes:(id)attrs;
-(void)drawInRect:(VGRect)rect withAttributes:(id)attrs;
@end

@interface NSArray : NSObject <VGFastEnum>
+(id)arrayWithObject:(id)o;
+(id)arrayWithObjects:(const id*)objects count:(unsigned long)cnt;
-(unsigned long)count;
-(id)objectAtIndex:(unsigned long)i;
-(id)firstObject; -(id)lastObject;
-(void)removeLastObject;
-(NSString*)componentsJoinedByString:(NSString*)sep;
@end
@interface NSMutableArray : NSArray
+(id)array;
-(void)addObject:(id)o;
-(void)removeAllObjects;
@end

@interface NSSet : NSObject <VGFastEnum>
-(unsigned long)count;
@end

@interface NSDictionary : NSObject <VGFastEnum>
+(id)dictionaryWithObjects:(const id*)objs forKeys:(const id*)keys count:(unsigned long)cnt;
-(id)objectForKey:(id)k;
@end
@interface NSMutableDictionary : NSDictionary
+(id)dictionary;
-(void)setObject:(id)o forKey:(id)k;
@end

@interface NSValue : NSObject
+(id)valueWithCGPoint:(VGPoint)p;
+(id)valueWithCGSize:(VGSize)s;
@end
@interface NSNumber : NSValue
+(id)numberWithDouble:(double)v;
+(id)numberWithInt:(int)v;
-(double)doubleValue;
-(int)intValue;
-(VGBOOL)boolValue;
@end

@interface NSIndexPath : NSObject
-(long)section;
-(long)row;
@end

@interface NSBundle : NSObject
+(id)mainBundle;
-(NSString*)bundleIdentifier;
@end

@interface NSCharacterSet : NSObject
+(id)whitespaceAndNewlineCharacterSet;
@end

@interface NSURL : NSObject
+(id)URLWithString:(NSString*)s;
-(NSString*)path;
@end

@interface NSURLRequest : NSObject
@end
@interface NSMutableURLRequest : NSURLRequest
+(id)requestWithURL:(NSURL*)url;
-(void)setHTTPMethod:(NSString*)m;
-(void)setValue:(NSString*)v forHTTPHeaderField:(NSString*)f;
-(void)setHTTPBody:(NSData*)d;
-(void)setCachePolicy:(unsigned long)p;
@end

@interface NSHTTPURLResponse : NSObject
-(long)statusCode;
@end

@interface NSURLSessionDataTask : NSObject
-(void)resume;
@end

@interface NSURLSession : NSObject
+(id)sharedSession;
-(NSURLSessionDataTask*)dataTaskWithRequest:(NSURLRequest*)req completionHandler:(void(^)(NSData* data, id response, id error))handler;
@end

@interface NSJSONSerialization : NSObject
+(NSData*)dataWithJSONObject:(id)obj options:(unsigned long)opt error:(id*)err;
+(id)JSONObjectWithData:(NSData*)data options:(unsigned long)opt error:(id*)err;
@end

@interface NSFileManager : NSObject
+(id)defaultManager;
-(NSArray*)contentsOfDirectoryAtPath:(NSString*)path error:(id*)err;
-(NSURL*)containerURLForSecurityApplicationGroupIdentifier:(id)gid;
@end

@interface NSUserDefaults : NSObject
+(id)standardUserDefaults;
-(id)stringForKey:(id)k;
-(VGBOOL)boolForKey:(id)k;
-(NSArray*)arrayForKey:(id)k;
-(NSDictionary*)dictionaryRepresentation;
-(void)setObject:(id)v forKey:(id)k;
-(void)setBool:(VGBOOL)v forKey:(id)k;
@end

@interface NSTimer : NSObject
+(id)scheduledTimerWithTimeInterval:(VGCGFloat)ti target:(id)t selector:(SEL)s userInfo:(id)u repeats:(VGBOOL)r;
@end

// ------------------------------------------------------------------ UIKit / CA
@class UIView, UIWindow, UIAlertAction, UITextField, UIFont;

@interface UIColor : NSObject
+(UIColor*)colorWithRed:(VGCGFloat)r green:(VGCGFloat)g blue:(VGCGFloat)b alpha:(VGCGFloat)a;
+(UIColor*)systemBackgroundColor;
+(UIColor*)secondarySystemGroupedBackgroundColor;
+(UIColor*)labelColor;
+(UIColor*)secondaryLabelColor;
+(UIColor*)systemBlueColor;
+(UIColor*)systemRedColor;
-(VGCGColorRef)CGColor;
-(void)setFill;
-(VGBOOL)getRed:(VGCGFloat*)r green:(VGCGFloat*)g blue:(VGCGFloat*)b alpha:(VGCGFloat*)a;
@end

@interface UIFont : NSObject
+(UIFont*)systemFontOfSize:(VGCGFloat)size weight:(VGCGFloat)weight;
+(UIFont*)boldSystemFontOfSize:(VGCGFloat)size;
@end

@interface UIBezierPath : NSObject
+(id)bezierPathWithRoundedRect:(VGRect)rect cornerRadius:(VGCGFloat)r;
-(void)fill;
@end

@interface UILabel : NSObject
@property(nonatomic) VGRect frame;
@property(nonatomic, copy) NSString* text;
@property(nonatomic, retain) UIFont* font;
@property(nonatomic, retain) UIColor* textColor;
@property(nonatomic) long textAlignment;
-(id)initWithFrame:(VGRect)frame;
@end

@interface CALayer : NSObject
@property(nonatomic) VGRect frame;
@property(nonatomic) VGRect bounds;
@property(nonatomic) VGCGFloat zPosition;
@property(nonatomic) VGBOOL hidden;
@property(nonatomic, copy) NSString* name;
@property(nonatomic, readonly) NSArray* sublayers;
@property(nonatomic, readonly) CALayer* superlayer;
@property(nonatomic) VGCGFloat cornerRadius;
@property(nonatomic) VGCGColorRef backgroundColor;
@property(nonatomic, retain) id contents;
@property(nonatomic) VGCGFloat contentsScale;
@property(nonatomic) VGCGColorRef shadowColor;
@property(nonatomic) float shadowOpacity;
@property(nonatomic) VGCGFloat shadowRadius;
@property(nonatomic) VGSize shadowOffset;
-(void)addSublayer:(CALayer*)l;
-(void)removeFromSuperlayer;
@end

@interface CAShapeLayer : CALayer
@property(nonatomic) VGCGPathRef path;
@property(nonatomic) VGCGColorRef fillColor;
@property(nonatomic) VGCGColorRef strokeColor;
@property(nonatomic) VGCGFloat lineWidth;
@end

@interface ASDisplayNode : NSObject
@property(nonatomic, readonly) UIView* view;
@property(nonatomic, readonly) CALayer* layer;
@property(nonatomic, readonly) VGRect bounds;
@property(nonatomic, readonly, getter=isNodeLoaded) VGBOOL nodeLoaded;
@property(nonatomic, copy) NSString* accessibilityLabel;
-(void)setNeedsLayout;
@end

@interface UIImage : NSObject
-(id)CGImage;
@end

@interface UIPasteboard : NSObject
+(id)generalPasteboard;
@property(nonatomic, copy) NSString* string;
@end

@interface UIView : NSObject
@property(nonatomic) VGRect frame;
@property(nonatomic) VGRect bounds;
@property(nonatomic) VGBOOL clipsToBounds;
@property(nonatomic, retain) id backgroundColor;
@property(nonatomic) unsigned long autoresizingMask;
@property(nonatomic) VGInsets safeAreaInsets;
@property(nonatomic, readonly) UIWindow* window;
@property(nonatomic, readonly) UIView* superview;
@property(nonatomic, readonly) NSArray* subviews;
@property(nonatomic, readonly) CALayer* layer;
@property(nonatomic, copy) NSString* accessibilityLabel;
-(id)initWithFrame:(VGRect)frame;
-(void)addSubview:(UIView*)v;
-(VGRect)convertRect:(VGRect)r fromView:(UIView*)v;
-(void)addGestureRecognizer:(id)gr;
-(void)endEditing:(VGBOOL)force;
@end

@interface UIButton : UIView
+(id)buttonWithType:(long)type;
-(void)setTitle:(id)t forState:(VGULong)state;
-(void)setTitleColor:(id)c forState:(VGULong)state;
-(void)addTarget:(id)target action:(SEL)sel forControlEvents:(VGULong)events;
@property(nonatomic) UIFont* font;
@end

@interface UITextField : UIView
@property(nonatomic, copy) NSString* text;
@property(nonatomic, copy) NSString* placeholder;
@property(nonatomic) VGBOOL secureTextEntry;
@property(nonatomic) long clearButtonMode;
@property(nonatomic) long autocorrectionType;
@property(nonatomic) long autocapitalizationType;
@end

@interface UIImageView : UIView
@property(nonatomic, retain) id image;
@end

@interface UITableViewCell : UIView
-(id)initWithStyle:(long)style reuseIdentifier:(NSString*)rid;
@property(nonatomic, readonly) UILabel* textLabel;
@property(nonatomic, readonly) UILabel* detailTextLabel;
@property(nonatomic, readonly) UIImageView* imageView;
@property(nonatomic) long accessoryType;
@property(nonatomic) long selectionStyle;
@property(nonatomic, readonly) UIView* contentView;
@end

@interface UITableView : UIView
-(void)reloadData;
-(void)deselectRowAtIndexPath:(NSIndexPath*)ip animated:(VGBOOL)a;
-(id)dequeueReusableCellWithIdentifier:(NSString*)rid;
@end

@interface UIBarButtonItem : NSObject
-(id)initWithTitle:(NSString*)title style:(long)style target:(id)target action:(SEL)action;
@end

@interface UINavigationItem : NSObject
@property(nonatomic, copy) NSString* title;
@property(nonatomic, retain) UIBarButtonItem* rightBarButtonItem;
@end

@interface UIViewController : NSObject
@property(nonatomic) UIView* view;
@property(nonatomic, readonly) NSArray* childViewControllers;
@property(nonatomic, readonly) UINavigationItem* navigationItem;
@property(nonatomic) long modalPresentationStyle;
-(UIViewController*)presentedViewController;
-(void)presentViewController:(UIViewController*)vc animated:(VGBOOL)a completion:(void(^)(void))c;
-(void)dismissViewControllerAnimated:(VGBOOL)a completion:(void(^)(void))c;
@end

@interface UIWindow : UIView
@property(nonatomic) UIViewController* rootViewController;
@end

@interface UIWindowScene : NSObject
@property(nonatomic, readonly) UIWindow* keyWindow;
@end

@interface UIApplication : NSObject
+(UIApplication*)sharedApplication;
@property(nonatomic, readonly) NSSet* connectedScenes;
@end

@interface UIAlertAction : NSObject
+(id)actionWithTitle:(NSString*)title style:(long)style handler:(void(^)(UIAlertAction* a))handler;
@end

@interface UIAlertController : UIViewController
+(id)alertControllerWithTitle:(NSString*)title message:(NSString*)message preferredStyle:(long)style;
-(void)addAction:(UIAlertAction*)a;
-(void)addTextFieldWithConfigurationHandler:(void(^)(UITextField* tf))h;
@property(nonatomic, readonly) NSArray* textFields;
@end

@interface UIGestureRecognizer : NSObject
@property(nonatomic) long state;
@property(nonatomic, readonly) UIView* view;
@property(nonatomic) VGBOOL cancelsTouchesInView;
@property(nonatomic) VGBOOL delaysTouchesEnded;
-(id)initWithTarget:(id)target action:(SEL)sel;
@end
@interface UITapGestureRecognizer : UIGestureRecognizer
@property(nonatomic) long numberOfTapsRequired;
@property(nonatomic) unsigned long numberOfTouchesRequired;
@end
@interface UILongPressGestureRecognizer : UIGestureRecognizer
@property(nonatomic) VGCGFloat minimumDuration;
@property(nonatomic) unsigned long numberOfTouchesRequired;
@end

// ------------------------------------------------------------------ константы
static NSString* const kNamesKey    = @"vg_names";
static NSString* const kAllKey      = @"vg_all";
static NSString* const kGhRepoKey   = @"vg_gh_repo";
static NSString* const kGhBranchKey = @"vg_gh_branch";
static NSString* const kGhPathKey   = @"vg_gh_path";
static NSString* const kGhTokenKey  = @"vg_gh_token";
static NSString* const kBadgeName   = @"vg_badge";
static NSString* const kAvatarName  = @"vg_avatar_badge";
static const void* kTrigKey         = "vg_trig_gestures";
static const void* kBarKey          = "vg_settings_bar";
static const void* kAvatarBadgeKey  = "vg_avatar_badge_ref";
static const void* kStateKey        = "vg_badge_state";

#define VG_DEFAULT_GH_REPO   @"shoxshavkatov-sudo/vibegram-badges"
#define VG_DEFAULT_GH_BRANCH @"main"
#define VG_DEFAULT_GH_PATH   @"badges.json"
#define VG_ADMIN_DIR         @"account-38370052050"
#define VG_ASSOC_RETAIN      1

static void VGPresentPanel(void);
static void VGShowToast(NSString* title, NSString* msg);
static id sBootstrap = nil;
static NSMutableArray* sAvatarBadges = nil;
static __weak UITableView* sAdminTable = nil;
static __weak UITextField* sAdminNameField = nil;
static __weak UIViewController* sAdminVC = nil;

// ------------------------------------------------------------------ базовое
static NSUserDefaults* VGD(void) { return [NSUserDefaults standardUserDefaults]; }

static NSString* VGCfgStr(NSString* key, NSString* def) {
    id v = [VGD() stringForKey:key];
    return ([v isKindOfClass:[NSString class]] && [(NSString*)v length] > 0) ? v : def;
}
static NSString* VGGhRepo(void)   { return VGCfgStr(kGhRepoKey, VG_DEFAULT_GH_REPO); }
static NSString* VGGhBranch(void) { return VGCfgStr(kGhBranchKey, VG_DEFAULT_GH_BRANCH); }
static NSString* VGGhPath(void)   { return VGCfgStr(kGhPathKey, VG_DEFAULT_GH_PATH); }
static NSString* VGGhToken(void)  { return VGCfgStr(kGhTokenKey, @""); }

static UIWindow* VGKeyWindow(void) {
    NSSet* scenes = [UIApplication sharedApplication].connectedScenes;
    Class wsCls = objc_getClass("UIWindowScene");
    if (!wsCls) return nil;
    for (id sc in scenes) {
        if ([sc isKindOfClass:wsCls]) {
            UIWindow* w = ((UIWindow*(*)(id, SEL))objc_msgSend)(sc, SEL_("keyWindow"));
            if (w) return w;
        }
    }
    return nil;
}

static UIViewController* VGTopVC(UIWindow* w) {
    if (!w) return nil;
    UIViewController* vc = w.rootViewController;
    if (!vc) return nil;
    for (int i = 0; i < 8 && vc.presentedViewController; i++) vc = vc.presentedViewController;
    if (!vc.view.window) vc = w.rootViewController;
    return vc;
}

static void VGShowToast(NSString* title, NSString* msg) {
    dispatch_async(VG_MAINQ, ^{
        UIViewController* vc = VGTopVC(VGKeyWindow());
        if (!vc) return;
        VGClass alertCls = objc_getClass("UIAlertController");
        if (!alertCls || [vc isKindOfClass:alertCls]) return;
        UIAlertController* a = ((UIAlertController*(*)(VGClass, SEL, id, id, long))objc_msgSend)(
            alertCls, SEL_("alertControllerWithTitle:message:preferredStyle:"), title, msg, 1);
        [a addAction:[UIAlertAction actionWithTitle:@"OK" style:0 handler:nil]];
        [vc presentViewController:a animated:VGYES completion:nil];
    });
}

// ------------------------------------------------------------------ список галочек
static NSArray* sNames = nil;
static VGBOOL sAllAvatars = VGNO;
static VGBOOL sAdmin = VGNO;
static NSString* sSyncStatus = @"локально";

static void VGReloadNames(void) {
    id a = [VGD() arrayForKey:kNamesKey];
    sNames = [a isKindOfClass:[NSArray class]] ? a : nil;
    if (sAdminTable) [sAdminTable reloadData];
}

static NSString* VGIconForKind(int k) {
    switch (k) {
        case 1: return @"✅";
        case 2: return @"⭐";
        case 3: return @"🤖";
        case 4: return @"⚠️";
        case 5: return @"🚫";
        case 6: return @"💎";
        case 7: return @"👑";
        default: return @"✅";
    }
}

static NSString* VGTitleForKind(int k) {
    switch (k) {
        case 1: return @"Verified (Синяя галочка)";
        case 2: return @"Premium (Золотая звезда)";
        case 3: return @"Bot Verified (Зелёная галочка)";
        case 4: return @"SCAM (Красный бейдж)";
        case 5: return @"FAKE (Оранжевый бейдж)";
        case 6: return @"VibeGram Dev / TON (Кристалл)";
        case 7: return @"VIP / Owner (Корона)";
        default: return @"Verified";
    }
}

static int VGKindForLabel(NSString* label, VGBOOL allowPrefix) {
    if (!label || [label length] == 0 || [sNames count] == 0) return 0;
    NSString* lowLabel = allowPrefix ? [label lowercaseString] : nil;
    int found = 0;
    for (id d in sNames) {
        if (![d isKindOfClass:[NSDictionary class]]) continue;
        id n = [d objectForKey:@"n"];
        id k = [d objectForKey:@"k"];
        if (![n isKindOfClass:[NSString class]] || ![k isKindOfClass:[NSNumber class]]) continue;
        NSString* name = (NSString*)n;
        int kv = [(NSNumber*)k intValue];
        if (kv < 1 || kv > 7) continue;
        if ([name caseInsensitiveCompare:label] == 0) {
            found = kv;
        } else if (allowPrefix && lowLabel) {
            NSString* ln = [name lowercaseString];
            if ([lowLabel hasPrefix:[ln stringByAppendingString:@","]] ||
                [lowLabel hasPrefix:[ln stringByAppendingString:@" "]] ||
                [lowLabel hasPrefix:[ln stringByAppendingString:@":"]]) {
                found = kv;
            }
        }
    }
    return found;
}
static int VGKindForName(NSString* name) {
    return VGKindForLabel(name, VGNO);
}

static NSString* VGTrim(id s) {
    if (![s isKindOfClass:[NSString class]]) return nil;
    return [s stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
}

static void VGNamesSet(NSString* name, int kind, VGBOOL add) {
    if (!name || [name length] == 0) return;
    NSMutableArray* keep = [NSMutableArray array];
    for (id d in sNames) {
        if (![d isKindOfClass:[NSDictionary class]]) continue;
        id n = [d objectForKey:@"n"];
        if (![n isKindOfClass:[NSString class]]) continue;
        if ([(NSString*)n caseInsensitiveCompare:name] == 0) continue;
        [keep addObject:d];
    }
    if (add && kind >= 1 && kind <= 7) {
        NSMutableDictionary* d = [NSMutableDictionary dictionary];
        [d setObject:name forKey:@"n"];
        [d setObject:[NSNumber numberWithInt:kind] forKey:@"k"];
        [keep addObject:d];
    }
    [VGD() setObject:keep forKey:kNamesKey];
    VGReloadNames();
}

static void VGNamesClear(void) {
    [VGD() setObject:[NSMutableArray array] forKey:kNamesKey];
    VGReloadNames();
}

// ------------------------------------------------------------------ GitHub Sync
static NSString* VGBuildJSONString(void) {
    NSMutableDictionary* root = [NSMutableDictionary dictionary];
    [root setObject:[NSNumber numberWithInt:1] forKey:@"version"];
    [root setObject:(sNames ? sNames : [NSMutableArray array]) forKey:@"badges"];
    NSData* data = [NSJSONSerialization dataWithJSONObject:root options:1 error:NULL];
    if (!data) return @"{\"version\":1,\"badges\":[]}";
    return [[NSString alloc] initWithData:data encoding:4];
}

static void VGFetchFromGitHub(VGBOOL notifyUser) {
    NSString* repo = VGGhRepo();
    NSString* branch = VGGhBranch();
    NSString* path = VGGhPath();
    if ([repo length] == 0 || [path length] == 0) return;

    NSString* urlStr = [NSString stringWithFormat:@"https://raw.githubusercontent.com/%@/%@/%@", repo, branch, path];
    NSURL* url = [NSURL URLWithString:urlStr];
    if (!url) return;

    NSMutableURLRequest* req = [NSMutableURLRequest requestWithURL:url];
    [req setCachePolicy:1];
    [req setValue:@"no-cache" forHTTPHeaderField:@"Cache-Control"];

    NSURLSessionDataTask* task = [[NSURLSession sharedSession] dataTaskWithRequest:req completionHandler:^(NSData* data, id resp, id err) {
        if (err || !data || [data length] == 0) {
            dispatch_async(VG_MAINQ, ^{
                sSyncStatus = @"ошибка сети";
                if (sAdminTable) [sAdminTable reloadData];
                if (notifyUser) VGShowToast(@"GitHub Sync", @"Не удалось скачать файл с GitHub.");
            });
            return;
        }
        long code = [resp isKindOfClass:[NSHTTPURLResponse class]] ? [(NSHTTPURLResponse*)resp statusCode] : 0;
        if (code != 200) {
            dispatch_async(VG_MAINQ, ^{
                sSyncStatus = [NSString stringWithFormat:@"HTTP %ld", code];
                if (sAdminTable) [sAdminTable reloadData];
                if (notifyUser) VGShowToast(@"GitHub Sync", [NSString stringWithFormat:@"GitHub вернул код %ld\n(%@)", code, urlStr]);
            });
            return;
        }
        id obj = [NSJSONSerialization JSONObjectWithData:data options:0 error:NULL];
        NSArray* arr = nil;
        if ([obj isKindOfClass:[NSDictionary class]]) {
            id b = [(NSDictionary*)obj objectForKey:@"badges"];
            if ([b isKindOfClass:[NSArray class]]) arr = b;
        } else if ([obj isKindOfClass:[NSArray class]]) {
            arr = (NSArray*)obj;
        }
        if (!arr) {
            dispatch_async(VG_MAINQ, ^{
                sSyncStatus = @"неверный JSON";
                if (sAdminTable) [sAdminTable reloadData];
                if (notifyUser) VGShowToast(@"GitHub Sync", @"Файл скачан, но формат JSON неверный.");
            });
            return;
        }
        dispatch_async(VG_MAINQ, ^{
            [VGD() setObject:arr forKey:kNamesKey];
            sSyncStatus = [NSString stringWithFormat:@"OK (%lu)", (unsigned long)[arr count]];
            VGReloadNames();
            if (notifyUser) VGShowToast(@"GitHub Sync", [NSString stringWithFormat:@"Загружено записей: %lu", (unsigned long)[arr count]]);
        });
    }];
    [task resume];
}

static void VGPublishToGitHub(void) {
    NSString* repo = VGGhRepo();
    NSString* branch = VGGhBranch();
    NSString* path = VGGhPath();
    NSString* token = VGGhToken();
    if ([token length] == 0) {
        VGShowToast(@"Нужен GitHub Token", @"Нажмите «⚙️ Настроить Repo / Token» и укажите GitHub PAT (ghp_...).");
        return;
    }

    NSString* apiUrlStr = [NSString stringWithFormat:@"https://api.github.com/repos/%@/contents/%@?ref=%@", repo, path, branch];
    NSURL* apiUrl = [NSURL URLWithString:apiUrlStr];
    if (!apiUrl) return;

    NSMutableURLRequest* getReq = [NSMutableURLRequest requestWithURL:apiUrl];
    [getReq setValue:[NSString stringWithFormat:@"Bearer %@", token] forHTTPHeaderField:@"Authorization"];
    [getReq setValue:@"application/vnd.github+json" forHTTPHeaderField:@"Accept"];

    NSURLSessionDataTask* t1 = [[NSURLSession sharedSession] dataTaskWithRequest:getReq completionHandler:^(NSData* data, id resp, id err) {
        NSString* sha = nil;
        if (!err && data) {
            id obj = [NSJSONSerialization JSONObjectWithData:data options:0 error:NULL];
            if ([obj isKindOfClass:[NSDictionary class]]) {
                id s = [(NSDictionary*)obj objectForKey:@"sha"];
                if ([s isKindOfClass:[NSString class]]) sha = s;
            }
        }
        NSString* jsonStr = VGBuildJSONString();
        NSData* jsonData = [jsonStr dataUsingEncoding:4];
        NSString* b64 = [jsonData base64EncodedStringWithOptions:0];

        NSMutableDictionary* body = [NSMutableDictionary dictionary];
        [body setObject:@"Update VibeGram badges via Admin Panel" forKey:@"message"];
        [body setObject:b64 forKey:@"content"];
        [body setObject:branch forKey:@"branch"];
        if (sha) [body setObject:sha forKey:@"sha"];

        NSData* bodyData = [NSJSONSerialization dataWithJSONObject:body options:0 error:NULL];
        NSString* putUrlStr = [NSString stringWithFormat:@"https://api.github.com/repos/%@/contents/%@", repo, path];
        NSMutableURLRequest* putReq = [NSMutableURLRequest requestWithURL:[NSURL URLWithString:putUrlStr]];
        [putReq setHTTPMethod:@"PUT"];
        [putReq setValue:[NSString stringWithFormat:@"Bearer %@", token] forHTTPHeaderField:@"Authorization"];
        [putReq setValue:@"application/vnd.github+json" forHTTPHeaderField:@"Accept"];
        [putReq setValue:@"application/json" forHTTPHeaderField:@"Content-Type"];
        [putReq setHTTPBody:bodyData];

        NSURLSessionDataTask* t2 = [[NSURLSession sharedSession] dataTaskWithRequest:putReq completionHandler:^(NSData* d2, id r2, id e2) {
            long code = [r2 isKindOfClass:[NSHTTPURLResponse class]] ? [(NSHTTPURLResponse*)r2 statusCode] : 0;
            if (!e2 && (code == 200 || code == 201)) {
                dispatch_async(VG_MAINQ, ^{
                    sSyncStatus = @"опубликовано";
                    if (sAdminTable) [sAdminTable reloadData];
                });
                VGShowToast(@"GitHub", @"✅ badges.json успешно обновлён на GitHub! Все клиенты увидят изменения.");
            } else {
                VGShowToast(@"Ошибка GitHub", [NSString stringWithFormat:@"Код ответа: %ld. Проверьте токен и репозиторий.", code]);
            }
        }];
        [t2 resume];
    }];
    [t1 resume];
}

// ------------------------------------------------------------------ гейт аккаунта 8305280978
static void VGScanDir(NSString* dir, VGBOOL* found) {
    if (!dir || *found) return;
    NSArray* items = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:dir error:NULL];
    for (id e in items) {
        if (![e isKindOfClass:[NSString class]]) continue;
        NSString* s = (NSString*)e;
        if ([s isEqualToString:VG_ADMIN_DIR] || [s isEqualToString:@"account-8305280978"]) {
            *found = VGYES;
            return;
        }
    }
}
static void VGCheckDataForAdminID(NSString* filePath, VGBOOL* found) {
    if (!filePath || *found) return;
    NSData* d = [NSData dataWithContentsOfFile:filePath];
    if (!d || [d length] < 5) return;
    const unsigned char* bytes = (const unsigned char*)[d bytes];
    unsigned long len = [d length];
    unsigned long long id1 = 8305280978ULL;
    unsigned long long id2 = 38370052050ULL;
    const unsigned char be5[5] = { 0x01, 0xEF, 0x04, 0x02, 0xD2 }; /* big-endian 8305280978 */
    if ((len >= 8 && (memmem(bytes, len, &id1, 8) || memmem(bytes, len, &id2, 8))) ||
        memmem(bytes, len, be5, 5) ||
        memmem(bytes, len, "8305280978", 10) ||
        memmem(bytes, len, "38370052050", 11)) {
        *found = VGYES;
    }
}
static void VGScanMetadataDir(NSString* metaDir, VGBOOL* found) {
    if (!metaDir || *found) return;
    NSArray* items = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:metaDir error:NULL];
    for (id e in items) {
        if (![e isKindOfClass:[NSString class]]) continue;
        NSString* p = [metaDir stringByAppendingPathComponent:(NSString*)e];
        VGCheckDataForAdminID(p, found);
        if (*found) return;
        NSArray* sub = [[NSFileManager defaultManager] contentsOfDirectoryAtPath:p error:NULL];
        for (id se in sub) {
            if ([se isKindOfClass:[NSString class]]) {
                VGCheckDataForAdminID([p stringByAppendingPathComponent:(NSString*)se], found);
                if (*found) return;
            }
        }
    }
}
static void VGRescanAdmin(void) {
    if (sAdmin) return;
    @autoreleasepool {
        VGBOOL found = VGNO;
        @try {
            NSFileManager* fm = [NSFileManager defaultManager];
            NSString* home = NSHomeDirectory();
            NSMutableArray* groups = [NSMutableArray array];
            [groups addObject:@"group.ph.telegra.Telegraph"];
            id bid = [[NSBundle mainBundle] bundleIdentifier];
            if ([bid isKindOfClass:[NSString class]] && [(NSString*)bid length] > 0) {
                [groups addObject:[NSString stringWithFormat:@"group.%@", bid]];
            }
            for (NSString* gid in groups) {
                NSURL* u = [fm containerURLForSecurityApplicationGroupIdentifier:gid];
                if (!u) continue;
                NSString* base = [u path];
                VGScanDir([base stringByAppendingPathComponent:@"telegram-data"], &found);
                VGScanDir(base, &found);
                VGScanMetadataDir([base stringByAppendingPathComponent:@"telegram-data/accounts-metadata"], &found);
                VGScanMetadataDir([base stringByAppendingPathComponent:@"accounts-metadata"], &found);
            }
            VGScanDir(home, &found);
            VGScanDir([home stringByAppendingPathComponent:@"telegram-data"], &found);
            VGScanDir([home stringByAppendingPathComponent:@"Documents"], &found);
            VGScanDir([home stringByAppendingPathComponent:@"Documents/telegram-data"], &found);
            VGScanDir([home stringByAppendingPathComponent:@"Library/Application Support"], &found);
            VGScanMetadataDir([home stringByAppendingPathComponent:@"telegram-data/accounts-metadata"], &found);
            VGScanMetadataDir([home stringByAppendingPathComponent:@"Documents/telegram-data/accounts-metadata"], &found);
            VGScanMetadataDir([home stringByAppendingPathComponent:@"Library/Caches/telegram-data/accounts-metadata"], &found);

            if (!found) {
                NSDictionary* all = [VGD() dictionaryRepresentation];
                for (id key in all) {
                    id val = [all objectForKey:key];
                    if ([val isKindOfClass:[NSNumber class]]) {
                        double dv = [(NSNumber*)val doubleValue];
                        if (dv == 8305280978.0 || dv == 38370052050.0) { found = VGYES; break; }
                    } else if ([val isKindOfClass:[NSString class]]) {
                        NSString* sv = (NSString*)val;
                        if ([sv isEqualToString:@"8305280978"] || [sv isEqualToString:@"38370052050"]) { found = VGYES; break; }
                    }
                }
            }
            sAdmin = found;
        } @catch (id e) {
            sAdmin = found;
        }
    }
}

// ------------------------------------------------------------------ рисование всех 7 бейджей
static VGCGColorRef VGBlue(void)   { return [UIColor colorWithRed:0.20 green:0.565 blue:0.925 alpha:1.0].CGColor; }
static VGCGColorRef VGGreen(void)  { return [UIColor colorWithRed:0.16 green:0.75 blue:0.46 alpha:1.0].CGColor; }
static VGCGColorRef VGWhite(void)  { return [UIColor colorWithRed:1.0 green:1.0 blue:1.0 alpha:1.0].CGColor; }

static const VGCGFloat VGRosettePts[24][2] = {
    {1.000, 0.000},{0.820, 0.220},{0.866, 0.500},{0.600, 0.600},
    {0.500, 0.866},{0.220, 0.820},{0.000, 1.000},{-0.220, 0.820},
    {-0.500, 0.866},{-0.600, 0.600},{-0.866, 0.500},{-0.820, 0.220},
    {-1.000, 0.000},{-0.820, -0.220},{-0.866, -0.500},{-0.600, -0.600},
    {-0.500, -0.866},{-0.220, -0.820},{0.000, -1.000},{0.220, -0.820},
    {0.500, -0.866},{0.600, -0.600},{0.866, -0.500},{0.820, -0.220}
};
static void VGDrawCheckColor(CAShapeLayer* bg, CAShapeLayer* tick, VGCGFloat d, VGCGColorRef fill) {
    VGCGFloat r = d * 0.5;
    VGCGPathRef p = CGPathCreateMutable();
    for (int i = 0; i < 24; i++) {
        VGCGFloat x = r + r * VGRosettePts[i][0];
        VGCGFloat y = r + r * VGRosettePts[i][1];
        if (i == 0) CGPathMoveToPoint(p, NULL, x, y); else CGPathAddLineToPoint(p, NULL, x, y);
    }
    CGPathCloseSubpath(p);
    bg.path = p; CGPathRelease(p);
    bg.fillColor = fill; bg.strokeColor = NULL; bg.lineWidth = 0.0; bg.hidden = VGNO;
    VGCGPathRef t = CGPathCreateMutable();
    CGPathMoveToPoint(t, NULL, d * 0.28, d * 0.53);
    CGPathAddLineToPoint(t, NULL, d * 0.44, d * 0.68);
    CGPathAddLineToPoint(t, NULL, d * 0.73, d * 0.34);
    tick.path = t; CGPathRelease(t);
    tick.fillColor = NULL; tick.strokeColor = VGWhite(); tick.lineWidth = d * 0.13; tick.hidden = VGNO;
}

static const VGCGFloat VGStarPts[10][2] = {
    {0.0,-1.0},{0.5878,-0.809},{0.9511,-0.309},{0.9511,0.309},{0.5878,0.809},
    {0.0,1.0},{-0.5878,0.809},{-0.9511,0.309},{-0.9511,-0.309},{-0.5878,-0.809}
};
static void VGDrawStar(CAShapeLayer* l, VGCGFloat d) {
    VGCGFloat R = d * 0.5, rr = d * 0.235;
    VGCGPathRef p = CGPathCreateMutable();
    for (int i = 0; i < 10; i++) {
        VGCGFloat rad = (i % 2 == 0) ? R : rr;
        VGCGFloat x = R + rad * VGStarPts[i][0], y = R + rad * VGStarPts[i][1];
        if (i == 0) CGPathMoveToPoint(p, NULL, x, y); else CGPathAddLineToPoint(p, NULL, x, y);
    }
    CGPathCloseSubpath(p);
    l.path = p; CGPathRelease(p);
    l.fillColor = [UIColor colorWithRed:1.0 green:0.78 blue:0.05 alpha:1.0].CGColor;
    l.strokeColor = [UIColor colorWithRed:0.80 green:0.58 blue:0.0 alpha:1.0].CGColor;
    l.lineWidth = d * 0.06; l.hidden = VGNO;
}

static void VGDrawDiamond(CAShapeLayer* l, CAShapeLayer* inner, VGCGFloat d) {
    VGCGFloat h = d * 0.5;
    VGCGPathRef p = CGPathCreateMutable();
    CGPathMoveToPoint(p, NULL, h, 0.0);
    CGPathAddLineToPoint(p, NULL, d, h);
    CGPathAddLineToPoint(p, NULL, h, d);
    CGPathAddLineToPoint(p, NULL, 0.0, h);
    CGPathCloseSubpath(p);
    l.path = p; CGPathRelease(p);
    l.fillColor = [UIColor colorWithRed:0.35 green:0.45 blue:0.98 alpha:1.0].CGColor;
    l.strokeColor = [UIColor colorWithRed:0.65 green:0.75 blue:1.0 alpha:1.0].CGColor;
    l.lineWidth = d * 0.06; l.hidden = VGNO;

    VGCGPathRef ip = CGPathCreateMutable();
    CGPathMoveToPoint(ip, NULL, h, d * 0.24);
    CGPathAddLineToPoint(ip, NULL, d * 0.76, h);
    CGPathAddLineToPoint(ip, NULL, h, d * 0.76);
    CGPathAddLineToPoint(ip, NULL, d * 0.24, h);
    CGPathCloseSubpath(ip);
    inner.path = ip; CGPathRelease(ip);
    inner.fillColor = [UIColor colorWithRed:0.80 green:0.90 blue:1.0 alpha:0.85].CGColor;
    inner.strokeColor = NULL; inner.hidden = VGNO;
}

static void VGDrawCrown(CAShapeLayer* l, VGCGFloat d) {
    VGCGPathRef p = CGPathCreateMutable();
    CGPathMoveToPoint(p, NULL, d * 0.10, d * 0.80);
    CGPathAddLineToPoint(p, NULL, d * 0.08, d * 0.30);
    CGPathAddLineToPoint(p, NULL, d * 0.32, d * 0.52);
    CGPathAddLineToPoint(p, NULL, d * 0.50, d * 0.20);
    CGPathAddLineToPoint(p, NULL, d * 0.68, d * 0.52);
    CGPathAddLineToPoint(p, NULL, d * 0.92, d * 0.30);
    CGPathAddLineToPoint(p, NULL, d * 0.90, d * 0.80);
    CGPathCloseSubpath(p);
    l.path = p; CGPathRelease(p);
    l.fillColor = [UIColor colorWithRed:1.0 green:0.76 blue:0.10 alpha:1.0].CGColor;
    l.strokeColor = [UIColor colorWithRed:0.82 green:0.52 blue:0.0 alpha:1.0].CGColor;
    l.lineWidth = d * 0.06; l.hidden = VGNO;
}

static void VGDrawPillTag(CALayer* c, NSString* text, UIColor* bgCol, VGCGFloat w, VGCGFloat h) {
    if (!NSFontAttributeName || !NSForegroundColorAttributeName) return;
    UIGraphicsBeginImageContextWithOptions(VGCGSizeMake(w, h), VGNO, 3.0);
    [bgCol setFill];
    [[UIBezierPath bezierPathWithRoundedRect:VGRectMake(0, 0, w, h) cornerRadius:3.5] fill];
    UIFont* f = [UIFont boldSystemFontOfSize:h * 0.62];
    UIColor* wc = [UIColor colorWithRed:1 green:1 blue:1 alpha:1];
    NSDictionary* attrs = @{NSFontAttributeName: f, NSForegroundColorAttributeName: wc};
    VGSize ts = [text sizeWithAttributes:attrs];
    [text drawInRect:VGRectMake((w - ts.width) * 0.5, (h - ts.height) * 0.5, ts.width, ts.height) withAttributes:attrs];
    UIImage* img = (UIImage*)UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    c.contents = [img CGImage];
    c.contentsScale = 3.0;
}

static UIImage* VGImageForKind(int kind, VGCGFloat h) {
    VGCGFloat w = (kind == 4 || kind == 5) ? (h * 2.35) : h;
    UIGraphicsBeginImageContextWithOptions(VGCGSizeMake(w, h), VGNO, 3.0);
    VGCGContextRef ctx = UIGraphicsGetCurrentContext();
    if (!ctx) { UIGraphicsEndImageContext(); return nil; }
    if (kind == 1 || kind == 3) {
        VGCGFloat r = h * 0.5;
        VGCGPathRef p = CGPathCreateMutable();
        for (int i = 0; i < 24; i++) {
            VGCGFloat x = r + r * VGRosettePts[i][0];
            VGCGFloat y = r + r * VGRosettePts[i][1];
            if (i == 0) CGPathMoveToPoint(p, NULL, x, y); else CGPathAddLineToPoint(p, NULL, x, y);
        }
        CGPathCloseSubpath(p);
        CGContextSetFillColorWithColor(ctx, kind == 1 ? VGBlue() : VGGreen());
        CGContextAddPath(ctx, p); CGContextFillPath(ctx); CGPathRelease(p);
        VGCGPathRef t = CGPathCreateMutable();
        CGPathMoveToPoint(t, NULL, h * 0.28, h * 0.53);
        CGPathAddLineToPoint(t, NULL, h * 0.44, h * 0.68);
        CGPathAddLineToPoint(t, NULL, h * 0.73, h * 0.34);
        CGContextSetStrokeColorWithColor(ctx, VGWhite());
        CGContextSetLineWidth(ctx, h * 0.13);
        CGContextAddPath(ctx, t); CGContextStrokePath(ctx); CGPathRelease(t);
    } else if (kind == 2) {
        VGCGFloat R = h * 0.5, rr = h * 0.235;
        VGCGPathRef p = CGPathCreateMutable();
        for (int i = 0; i < 10; i++) {
            VGCGFloat rad = (i % 2 == 0) ? R : rr;
            VGCGFloat x = R + rad * VGStarPts[i][0], y = R + rad * VGStarPts[i][1];
            if (i == 0) CGPathMoveToPoint(p, NULL, x, y); else CGPathAddLineToPoint(p, NULL, x, y);
        }
        CGPathCloseSubpath(p);
        CGContextSetFillColorWithColor(ctx, [UIColor colorWithRed:1.0 green:0.78 blue:0.05 alpha:1.0].CGColor);
        CGContextAddPath(ctx, p); CGContextFillPath(ctx); CGPathRelease(p);
    } else if (kind == 4 || kind == 5) {
        UIColor* bg = (kind == 4)
            ? [UIColor colorWithRed:0.90 green:0.20 blue:0.20 alpha:1.0]
            : [UIColor colorWithRed:0.95 green:0.48 blue:0.12 alpha:1.0];
        [bg setFill];
        [[UIBezierPath bezierPathWithRoundedRect:VGRectMake(0, h * 0.15, w, h * 0.70) cornerRadius:4.0] fill];
        if (NSFontAttributeName && NSForegroundColorAttributeName) {
            NSString* txt = (kind == 4) ? @"SCAM" : @"FAKE";
            UIFont* f = [UIFont boldSystemFontOfSize:h * 0.44];
            NSDictionary* attrs = @{NSFontAttributeName: f, NSForegroundColorAttributeName: [UIColor colorWithRed:1 green:1 blue:1 alpha:1]};
            VGSize ts = [txt sizeWithAttributes:attrs];
            [txt drawInRect:VGRectMake((w - ts.width) * 0.5, (h - ts.height) * 0.5, ts.width, ts.height) withAttributes:attrs];
        }
    } else if (kind == 6) {
        VGCGFloat m = h * 0.5;
        VGCGPathRef p = CGPathCreateMutable();
        CGPathMoveToPoint(p, NULL, m, 0.0); CGPathAddLineToPoint(p, NULL, h, m);
        CGPathAddLineToPoint(p, NULL, m, h); CGPathAddLineToPoint(p, NULL, 0.0, m);
        CGPathCloseSubpath(p);
        CGContextSetFillColorWithColor(ctx, [UIColor colorWithRed:0.35 green:0.45 blue:0.98 alpha:1.0].CGColor);
        CGContextAddPath(ctx, p); CGContextFillPath(ctx); CGPathRelease(p);
    } else if (kind == 7) {
        VGCGPathRef p = CGPathCreateMutable();
        CGPathMoveToPoint(p, NULL, h * 0.10, h * 0.80); CGPathAddLineToPoint(p, NULL, h * 0.08, h * 0.30);
        CGPathAddLineToPoint(p, NULL, h * 0.32, h * 0.52); CGPathAddLineToPoint(p, NULL, h * 0.50, h * 0.20);
        CGPathAddLineToPoint(p, NULL, h * 0.68, h * 0.52); CGPathAddLineToPoint(p, NULL, h * 0.92, h * 0.30);
        CGPathAddLineToPoint(p, NULL, h * 0.90, h * 0.80);
        CGPathCloseSubpath(p);
        CGContextSetFillColorWithColor(ctx, [UIColor colorWithRed:1.0 green:0.76 blue:0.10 alpha:1.0].CGColor);
        CGContextAddPath(ctx, p); CGContextFillPath(ctx); CGPathRelease(p);
    }
    UIImage* img = (UIImage*)UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return img;
}

static CALayer* VGSubNamed(CALayer* host, NSString* name) {
    for (CALayer* l in host.sublayers) if ([l.name isEqualToString:name]) return l;
    return nil;
}
static void VGBadgeDraw(CALayer* c, int kind, VGCGFloat w, VGCGFloat h) {
    NSArray* subs = c.sublayers;
    if ([subs count] < 2) return;
    CAShapeLayer* a = [subs objectAtIndex:0];
    CAShapeLayer* b = [subs objectAtIndex:1];
    c.contents = nil;
    a.hidden = VGYES; b.hidden = VGYES;
    switch (kind) {
        case 1: VGDrawCheckColor(a, b, h, VGBlue()); break;
        case 2: VGDrawStar(a, h); break;
        case 3: VGDrawCheckColor(a, b, h, VGGreen()); break;
        case 4: VGDrawPillTag(c, @"SCAM", [UIColor colorWithRed:0.90 green:0.20 blue:0.20 alpha:1.0], w, h); break;
        case 5: VGDrawPillTag(c, @"FAKE", [UIColor colorWithRed:0.95 green:0.48 blue:0.12 alpha:1.0], w, h); break;
        case 6: VGDrawDiamond(a, b, h); break;
        case 7: VGDrawCrown(a, h); break;
        default: VGDrawCheckColor(a, b, h, VGBlue()); break;
    }
}
static CALayer* VGBadgeLayer(CALayer* host, NSString* name) {
    CALayer* c = VGSubNamed(host, name);
    if (c) return c;
    c = [CALayer new];
    c.name = name; c.zPosition = 9999.0; c.hidden = VGYES;
    [c addSublayer:[CAShapeLayer new]];
    [c addSublayer:[CAShapeLayer new]];
    [host addSublayer:c];
    return c;
}
static void VGBadgeHide(CALayer* host, NSString* name) {
    CALayer* c = VGSubNamed(host, name);
    if (c) c.hidden = VGYES;
}
static void VGBadgeShow(CALayer* c, int kind, VGRect rect) {
    if (!c || rect.size.height < 4.0) return;
    id st = objc_getAssociatedObject(c, kStateKey);
    int oldKind = -1; VGCGFloat oldW = -1.0;
    if ([st isKindOfClass:[NSNumber class]]) {
        double v = [(NSNumber*)st doubleValue];
        oldKind = (int)(v / 10000.0);
        oldW = (VGCGFloat)(v - (double)oldKind * 10000.0);
    }
    if (oldKind != kind || VGAbs(oldW - rect.size.width) > 0.01) {
        VGBadgeDraw(c, kind, rect.size.width, rect.size.height);
        objc_setAssociatedObject(c, kStateKey, [NSNumber numberWithDouble:(double)kind * 10000.0 + rect.size.width], VG_ASSOC_RETAIN);
    }
    c.frame = rect;
    c.hidden = VGNO;
}

// ------------------------------------------------------------------ поиск имени
static VGBOOL VGNodeClassIs(UIView* v, const char* needle) {
    SEL s = SEL_("asyncdisplaykit_node");
    if (![v respondsToSelector:s]) return VGNO;
    id node = ((id(*)(id, SEL))objc_msgSend)(v, s);
    if (!node) return VGNO;
    const char* n = class_getName(object_getClass(node));
    return (n && strstr(n, needle)) ? VGYES : VGNO;
}
static VGBOOL VGFindTextRect(UIView* container, NSString* title, VGCGFloat fontSize, VGCGFloat weight, VGRect* out) {
    UIFont* font = [UIFont systemFontOfSize:fontSize weight:weight];
    VGSize expect = [title sizeWithAttributes:@{NSFontAttributeName: font}];
    VGCGFloat tol = 16.0 + expect.width * 0.35;
    NSMutableArray* stack = [NSMutableArray arrayWithObject:container];
    VGBOOL ok = VGNO;
    VGRect best = VGRectMake(0, 0, 0, 0);
    VGCGFloat bestScore = 1e9;
    int visited = 0;
    while ([stack count] > 0 && visited++ < 400) {
        UIView* v = [stack lastObject];
        [stack removeLastObject];
        if (VGNodeClassIs(v, "TextNode")) {
            VGRect r = [container convertRect:v.bounds fromView:v];
            if (r.size.height >= 13.0 && r.size.height <= 34.0 && r.size.width > 0.0) {
                VGCGFloat score = VGAbs(r.size.width - expect.width);
                if (score < bestScore) { bestScore = score; best = r; ok = VGYES; }
            }
        }
        for (UIView* sub in v.subviews) if (sub) [stack addObject:sub];
    }
    if (ok && bestScore <= tol) { *out = best; return VGYES; }
    return VGNO;
}
static void VGDecorEx(UIView* host, NSString* label, VGCGFloat fontSize, VGCGFloat weight, VGBOOL allowPrefix) {
    CALayer* hostLayer = host.layer;
    if (!hostLayer) return;
    int kind = VGKindForLabel(label, allowPrefix);
    if (kind == 0) { VGBadgeHide(hostLayer, kBadgeName); return; }
    NSString* matchTitle = label;
    if (allowPrefix) {
        for (id d in sNames) {
            if (![d isKindOfClass:[NSDictionary class]]) continue;
            id n = [d objectForKey:@"n"];
            if ([n isKindOfClass:[NSString class]]) {
                NSString* ln = [(NSString*)n lowercaseString];
                NSString* ll = [label lowercaseString];
                if ([ll hasPrefix:[ln stringByAppendingString:@","]] ||
                    [ll hasPrefix:[ln stringByAppendingString:@" "]] ||
                    [ll hasPrefix:[ln stringByAppendingString:@":"]]) {
                    matchTitle = (NSString*)n;
                    break;
                }
            }
        }
    }
    VGRect r;
    if (!VGFindTextRect(host, matchTitle, fontSize, weight, &r)) { VGBadgeHide(hostLayer, kBadgeName); return; }
    VGCGFloat h = VGClamp(r.size.height * 0.72, 12.0, 18.0);
    VGCGFloat w = (kind == 4 || kind == 5) ? (h * 2.55) : h;
    VGBadgeShow(VGBadgeLayer(hostLayer, kBadgeName), kind,
                VGRectMake(r.origin.x + r.size.width + 3.0, r.origin.y + (r.size.height - h) * 0.5, w, h));
}
static void VGDecor(UIView* host, NSString* label, VGCGFloat fontSize, VGCGFloat weight) {
    VGDecorEx(host, label, fontSize, weight, VGNO);
}

// ------------------------------------------------------------------ хуки
static VGIMP oChatTitle, oNavTitle, oRowLayout, oRowSetLabel, oChatListLayout, oChatListSetLabel, oHeaderLayout, oAvatar, oScreenAppear;
void VGSetupSettingsCard(id vcRef);

static void vgChatListLayout(id self, SEL _cmd) {
    if (oChatListLayout) ((void(*)(id, SEL))oChatListLayout)(self, _cmd);
    if ([sNames count] == 0) return;
    @try { @autoreleasepool {
        ASDisplayNode* node = (ASDisplayNode*)self;
        if (![node isNodeLoaded]) return;
        VGDecorEx(node.view, node.accessibilityLabel, 16.0, 0.3, VGYES);
    } } @catch (id e) {}
}
static void vgChatListSetLabel(id self, SEL _cmd, NSString* label) {
    if (oChatListSetLabel) ((void(*)(id, SEL, id))oChatListSetLabel)(self, _cmd, label);
    if ([sNames count] == 0) return;
    @try { [(ASDisplayNode*)self setNeedsLayout]; } @catch (id e) {}
}
static void vgHeaderLayout(id self, SEL _cmd) {
    if (oHeaderLayout) ((void(*)(id, SEL))oHeaderLayout)(self, _cmd);
    if ([sNames count] == 0) return;
    @try { @autoreleasepool {
        ASDisplayNode* node = (ASDisplayNode*)self;
        if (![node isNodeLoaded]) return;
        VGDecor(node.view, node.accessibilityLabel, 24.0, 0.3);
    } } @catch (id e) {}
}

static void vgChatTitleLayout(id self, SEL _cmd) {
    if (oChatTitle) ((void(*)(id, SEL))oChatTitle)(self, _cmd);
    if ([sNames count] == 0) return;
    @try { @autoreleasepool { VGDecor((UIView*)self, [(UIView*)self accessibilityLabel], 17.0, 0.3); } } @catch (id e) {}
}
static void vgNavTitleLayout(id self, SEL _cmd) {
    if (oNavTitle) ((void(*)(id, SEL))oNavTitle)(self, _cmd);
    if ([sNames count] == 0) return;
    @try { @autoreleasepool { VGDecor((UIView*)self, [(UIView*)self accessibilityLabel], 17.0, 0.3); } } @catch (id e) {}
}
static void vgRowLayout(id self, SEL _cmd) {
    if (oRowLayout) ((void(*)(id, SEL))oRowLayout)(self, _cmd);
    if ([sNames count] == 0) return;
    @try { @autoreleasepool {
        ASDisplayNode* node = (ASDisplayNode*)self;
        if (![node isNodeLoaded]) return;
        VGDecor(node.view, node.accessibilityLabel, 17.0, 0.0);
    } } @catch (id e) {}
}
static void vgRowSetLabel(id self, SEL _cmd, NSString* label) {
    if (oRowSetLabel) ((void(*)(id, SEL, id))oRowSetLabel)(self, _cmd, label);
    if ([sNames count] == 0) return;
    @try { [(ASDisplayNode*)self setNeedsLayout]; } @catch (id e) {}
}
static void vgAvatarLayout(id self, SEL _cmd) {
    if (oAvatar) ((void(*)(id, SEL))oAvatar)(self, _cmd);
    if (!sAllAvatars) return;
    @try { @autoreleasepool {
        ASDisplayNode* node = (ASDisplayNode*)self;
        if (![node isNodeLoaded]) return;
        UIView* v = node.view;
        UIView* parent = v.superview;
        if (!v || !parent || !parent.layer) return;
        VGRect f = v.frame;
        if (f.size.width < 24.0 || f.size.height < 24.0) return;
        VGCGFloat d = VGClamp(f.size.width * 0.36, 10.0, 18.0);
        CALayer* badge = objc_getAssociatedObject(v, kAvatarBadgeKey);
        if (!badge) {
            CALayer* c = [CALayer new];
            c.name = kAvatarName; c.zPosition = 9999.0;
            [c addSublayer:[CAShapeLayer new]];
            [c addSublayer:[CAShapeLayer new]];
            objc_setAssociatedObject(v, kAvatarBadgeKey, c, VG_ASSOC_RETAIN);
            [sAvatarBadges addObject:c];
            badge = c;
        }
        if (badge.superlayer != parent.layer) { [badge removeFromSuperlayer]; [parent.layer addSublayer:badge]; }
        VGBadgeShow(badge, 1, VGRectMake(f.origin.x + f.size.width - d * 0.80, f.origin.y + f.size.height - d * 0.80, d, d));
    } } @catch (id e) {}
}
static void vgScreenAppear(id self, SEL _cmd, VGBOOL animated) {
    if (oScreenAppear) ((void(*)(id, SEL, VGBOOL))oScreenAppear)(self, _cmd, animated);
    if (!sAdmin) return;
    __weak id wself = self;
    VG_AFTER(0.35, ^{ @try { VGSetupSettingsCard(wself); } @catch (id e) {} });
}

// ------------------------------------------------------------------ видимая нативная карточка в Настройках (в стиле iOS)
static void VGDrawGearIcon(CALayer* host, VGCGFloat size) {
    VGCGFloat c = size * 0.5;
    host.backgroundColor = [UIColor colorWithRed:0.0 green:0.478 blue:1.0 alpha:1.0].CGColor;
    host.cornerRadius = 7.0;
    CAShapeLayer* ring = [CAShapeLayer new];
    VGCGPathRef rp = CGPathCreateMutable();
    CGPathAddArc(rp, NULL, c, c, size * 0.25, 0.0, 2.0 * VG_PI, VGNO);
    CGPathCloseSubpath(rp);
    ring.path = rp; CGPathRelease(rp);
    ring.fillColor = NULL; ring.strokeColor = VGWhite(); ring.lineWidth = 2.2;
    [host addSublayer:ring];
    CAShapeLayer* dot = [CAShapeLayer new];
    VGCGPathRef dp = CGPathCreateMutable();
    CGPathAddArc(dp, NULL, c, c, size * 0.09, 0.0, 2.0 * VG_PI, VGNO);
    CGPathCloseSubpath(dp);
    dot.path = dp; CGPathRelease(dp);
    dot.fillColor = VGWhite(); dot.strokeColor = NULL;
    [host addSublayer:dot];
}

static void VGSetupSettingsCardOnView(UIView* v) {
    @try {
        if (!v || !v.window) return;
        VGCGFloat W = v.bounds.size.width;
        VGCGFloat H = v.bounds.size.height;
        if (W < 200.0 || H < 300.0) return;

        UIView* existing = (UIView*)objc_getAssociatedObject(v, kBarKey);
        VGCGFloat topSafe = v.safeAreaInsets.top;
        if (topSafe < 20.0) topSafe = 47.0;
        VGCGFloat rowH = 34.0;
        VGCGFloat pillW = 136.0;
        VGCGFloat yPos = topSafe + 6.0;

        if (existing) {
            existing.frame = VGRectMake(14.0, yPos, pillW, rowH);
            return;
        }

        UIButton* card = [UIButton buttonWithType:1];
        if (!card) return;
        card.frame = VGRectMake(14.0, yPos, pillW, rowH);
        card.backgroundColor = [UIColor secondarySystemGroupedBackgroundColor];
        card.layer.cornerRadius = 17.0;
        card.layer.zPosition = 9000.0;
        card.layer.shadowColor = [UIColor colorWithRed:0 green:0 blue:0 alpha:1].CGColor;
        card.layer.shadowOpacity = 0.16f;
        card.layer.shadowRadius = 6.0;
        card.layer.shadowOffset = VGCGSizeMake(0.0, 2.0);
        [card setTitle:@"" forState:0];

        CALayer* iconBox = [CALayer new];
        iconBox.frame = VGRectMake(6.0, (rowH - 22.0) * 0.5, 22.0, 22.0);
        VGDrawGearIcon(iconBox, 22.0);
        [card.layer addSublayer:iconBox];

        Class lblCls = objc_getClass("UILabel");
        if (lblCls) {
            UILabel* titleLbl = ((UILabel*(*)(Class, SEL))objc_msgSend)(lblCls, SEL_("alloc"));
            titleLbl = ((UILabel*(*)(id, SEL, VGRect))objc_msgSend)(titleLbl, SEL_("initWithFrame:"), VGRectMake(34.0, 0.0, pillW - 50.0, rowH));
            titleLbl.text = @"Админ";
            titleLbl.font = [UIFont systemFontOfSize:15.0 weight:0.2];
            titleLbl.textColor = [UIColor labelColor];
            [card addSubview:(UIView*)titleLbl];

            UILabel* chev = ((UILabel*(*)(Class, SEL))objc_msgSend)(lblCls, SEL_("alloc"));
            chev = ((UILabel*(*)(id, SEL, VGRect))objc_msgSend)(chev, SEL_("initWithFrame:"), VGRectMake(pillW - 22.0, 0.0, 14.0, rowH));
            chev.text = @"›";
            chev.font = [UIFont systemFontOfSize:19.0 weight:0.2];
            chev.textColor = [UIColor secondaryLabelColor];
            [card addSubview:(UIView*)chev];
        }

        [card addTarget:sBootstrap action:SEL_("vgBarTap:") forControlEvents:64];
        [v addSubview:card];
        objc_setAssociatedObject(v, kBarKey, card, VG_ASSOC_RETAIN);
    } @catch (id e) {}
}

void VGSetupSettingsCard(id vcRef) {
    UIViewController* vc = (UIViewController*)vcRef;
    if (vc && vc.view) VGSetupSettingsCardOnView(vc.view);
}

// ------------------------------------------------------------------ полноценный экран Админ-панели (UITableViewStyleInsetGrouped)
static void VGShowGitHubConfigAlert(void) {
    UIViewController* vc = VGTopVC(VGKeyWindow());
    if (!vc) return;
    VGClass alertCls = objc_getClass("UIAlertController");
    if (!alertCls) return;
    UIAlertController* cfg = ((UIAlertController*(*)(VGClass, SEL, id, id, long))objc_msgSend)(
        alertCls, SEL_("alertControllerWithTitle:message:preferredStyle:"), @"Настройки GitHub", @"Укажите owner/repo, файл и GitHub PAT Token:", 1);
    __weak UIAlertController* wcfg = cfg;
    [cfg addTextFieldWithConfigurationHandler:^(UITextField* tf) { tf.placeholder = @"owner/repo"; tf.text = VGGhRepo(); }];
    [cfg addTextFieldWithConfigurationHandler:^(UITextField* tf) { tf.placeholder = @"badges.json"; tf.text = VGGhPath(); }];
    [cfg addTextFieldWithConfigurationHandler:^(UITextField* tf) { tf.placeholder = @"GitHub PAT Token (ghp_...)"; tf.text = VGGhToken(); tf.secureTextEntry = VGYES; }];
    [cfg addAction:[UIAlertAction actionWithTitle:@"Сохранить" style:0 handler:^(UIAlertAction* a2) {
        (void)a2;
        NSArray* tfs = wcfg.textFields;
        if ([tfs count] >= 3) {
            NSString* r = VGTrim([(UITextField*)[tfs objectAtIndex:0] text]);
            NSString* p = VGTrim([(UITextField*)[tfs objectAtIndex:1] text]);
            NSString* t = VGTrim([(UITextField*)[tfs objectAtIndex:2] text]);
            if ([r length] > 0) [VGD() setObject:r forKey:kGhRepoKey];
            if ([p length] > 0) [VGD() setObject:p forKey:kGhPathKey];
            if (t) [VGD() setObject:t forKey:kGhTokenKey];
        }
        if (sAdminTable) [sAdminTable reloadData];
    }]];
    [cfg addAction:[UIAlertAction actionWithTitle:@"Отмена" style:1 handler:nil]];
    [vc presentViewController:cfg animated:VGYES completion:nil];
}

static long vgNumberOfSections(id self, SEL _cmd, id tv) { return 4; }

static long vgNumberOfRows(id self, SEL _cmd, id tv, long section) {
    if (section == 0) return 8; /* поле имени + 7 видов галочек */
    if (section == 1) { unsigned long c = [sNames count]; return c > 0 ? (long)c : 1; }
    if (section == 2) return 4; /* GitHub Sync */
    return 2;                   /* Прочее */
}

static id vgTitleForHeader(id self, SEL _cmd, id tv, long section) {
    if (section == 0) return @"Выдать галочку / бейдж";
    if (section == 1) return @"Выданные галочки (нажмите чтобы снять)";
    if (section == 2) return [NSString stringWithFormat:@"GitHub Sync (%@)", sSyncStatus];
    return @"Дополнительно";
}

static id vgCellForRow(id self, SEL _cmd, id tv, NSIndexPath* ip) {
    long sec = [ip section];
    long row = [ip row];
    Class cellCls = objc_getClass("UITableViewCell");
    UITableView* table = (UITableView*)tv;

    if (sec == 0 && row == 0) {
        UITableViewCell* cell = [table dequeueReusableCellWithIdentifier:@"vg_input"];
        if (!cell) {
            cell = ((UITableViewCell*(*)(id, SEL, long, id))objc_msgSend)([cellCls alloc], SEL_("initWithStyle:reuseIdentifier:"), 0, @"vg_input");
            cell.selectionStyle = 0;
            Class tfCls = objc_getClass("UITextField");
            UITextField* tf = ((UITextField*(*)(id, SEL, VGRect))objc_msgSend)([tfCls alloc], SEL_("initWithFrame:"), VGRectMake(16.0, 4.0, 300.0, 36.0));
            tf.placeholder = @"Имя (как отображается в Telegram)";
            tf.clearButtonMode = 1;
            tf.autocorrectionType = 1;
            tf.autocapitalizationType = 0;
            tf.autoresizingMask = 2; /* FlexibleWidth */
            [cell.contentView addSubview:tf];
            sAdminNameField = tf;
        }
        return cell;
    }

    UITableViewCell* cell = [table dequeueReusableCellWithIdentifier:@"vg_sub"];
    if (!cell) {
        cell = ((UITableViewCell*(*)(id, SEL, long, id))objc_msgSend)([cellCls alloc], SEL_("initWithStyle:reuseIdentifier:"), 3 /* Subtitle */, @"vg_sub");
    }
    cell.accessoryType = 0;
    cell.selectionStyle = 1;
    cell.imageView.image = nil;
    cell.textLabel.textColor = [UIColor labelColor];
    cell.detailTextLabel.textColor = [UIColor secondaryLabelColor];
    cell.detailTextLabel.text = nil;

    if (sec == 0) {
        int kind = (int)row; /* 1..7 */
        cell.imageView.image = VGImageForKind(kind, 20.0);
        cell.textLabel.text = VGTitleForKind(kind);
        cell.textLabel.textColor = [UIColor systemBlueColor];
        cell.accessoryType = 1;
    } else if (sec == 1) {
        if ([sNames count] == 0) {
            cell.textLabel.text = @"Список пуст";
            cell.textLabel.textColor = [UIColor secondaryLabelColor];
            cell.selectionStyle = 0;
        } else {
            NSDictionary* d = [sNames objectAtIndex:(unsigned long)row];
            NSString* n = [d objectForKey:@"n"];
            int k = [(NSNumber*)[d objectForKey:@"k"] intValue];
            cell.imageView.image = VGImageForKind(k, 20.0);
            cell.textLabel.text = n;
            cell.detailTextLabel.text = [NSString stringWithFormat:@"%@ — нажмите, чтобы снять", VGTitleForKind(k)];
        }
    } else if (sec == 2) {
        if (row == 0) {
            cell.textLabel.text = @"Настроить Repo / Token";
            cell.detailTextLabel.text = [NSString stringWithFormat:@"%@ (%@)", VGGhRepo(), VGGhPath()];
            cell.accessoryType = 1;
        } else if (row == 1) {
            cell.textLabel.text = @"Опубликовать badges.json на GitHub";
            cell.textLabel.textColor = [UIColor systemBlueColor];
        } else if (row == 2) {
            cell.textLabel.text = @"Скачать badges.json с GitHub";
            cell.textLabel.textColor = [UIColor systemBlueColor];
        } else {
            cell.textLabel.text = @"Скопировать JSON в буфер";
        }
    } else {
        if (row == 0) {
            cell.textLabel.text = @"Галочка на всех аватарках";
            cell.detailTextLabel.text = sAllAvatars ? @"Включено" : @"Выключено";
            cell.accessoryType = sAllAvatars ? 3 /* Checkmark */ : 0;
        } else {
            cell.textLabel.text = @"Очистить весь список";
            cell.textLabel.textColor = [UIColor systemRedColor];
        }
    }
    return cell;
}

static void vgDidSelectRow(id self, SEL _cmd, id tv, NSIndexPath* ip) {
    UITableView* table = (UITableView*)tv;
    [table deselectRowAtIndexPath:ip animated:VGYES];
    long sec = [ip section];
    long row = [ip row];

    if (sec == 0 && row >= 1 && row <= 7) {
        NSString* name = VGTrim(sAdminNameField ? sAdminNameField.text : nil);
        if (!name || [name length] == 0) {
            VGShowToast(@"Укажите имя", @"Введите имя пользователя в поле выше.");
            return;
        }
        VGNamesSet(name, (int)row, VGYES);
        [table endEditing:VGYES];
    } else if (sec == 1 && [sNames count] > 0) {
        NSDictionary* d = [sNames objectAtIndex:(unsigned long)row];
        NSString* n = [d objectForKey:@"n"];
        if (n) VGNamesSet(n, 0, VGNO);
    } else if (sec == 2) {
        if (row == 0) VGShowGitHubConfigAlert();
        else if (row == 1) VGPublishToGitHub();
        else if (row == 2) VGFetchFromGitHub(VGYES);
        else {
            [[UIPasteboard generalPasteboard] setString:VGBuildJSONString()];
            VGShowToast(@"Скопировано", @"JSON скопирован в буфер обмена.");
        }
    } else if (sec == 3) {
        if (row == 0) {
            sAllAvatars = !sAllAvatars;
            [VGD() setBool:sAllAvatars forKey:kAllKey];
            [table reloadData];
        } else if (row == 1) {
            VGNamesClear();
        }
    }
}

static void vgCloseAdminPanel(id self, SEL _cmd, id sender) {
    if (sAdminVC) {
        [sAdminVC dismissViewControllerAnimated:VGYES completion:nil];
        sAdminVC = nil; sAdminTable = nil; sAdminNameField = nil;
    }
}

static Class sAdminTableVCCls = nil;

static void VGPresentPanel(void) {
    if (!sAdmin) return;
    UIViewController* top = VGTopVC(VGKeyWindow());
    if (!top) return;

    if (!sAdminTableVCCls) {
        Class base = objc_getClass("UITableViewController");
        if (!base) return;
        sAdminTableVCCls = objc_allocateClassPair(base, "VGAdminTableViewController", 0);
        if (!sAdminTableVCCls) return;
        class_addMethod(sAdminTableVCCls, SEL_("numberOfSectionsInTableView:"), (VGIMP)vgNumberOfSections, "q@:@");
        class_addMethod(sAdminTableVCCls, SEL_("tableView:numberOfRowsInSection:"), (VGIMP)vgNumberOfRows, "q@:@q");
        class_addMethod(sAdminTableVCCls, SEL_("tableView:titleForHeaderInSection:"), (VGIMP)vgTitleForHeader, "@@:@q");
        class_addMethod(sAdminTableVCCls, SEL_("tableView:cellForRowAtIndexPath:"), (VGIMP)vgCellForRow, "@@:@@");
        class_addMethod(sAdminTableVCCls, SEL_("tableView:didSelectRowAtIndexPath:"), (VGIMP)vgDidSelectRow, "v@:@@");
        objc_registerClassPair(sAdminTableVCCls);
    }

    UIViewController* tvc = ((UIViewController*(*)(id, SEL, long))objc_msgSend)([sAdminTableVCCls alloc], SEL_("initWithStyle:"), 2 /* UITableViewStyleInsetGrouped */);
    tvc.navigationItem.title = @"Админ-панель VibeGram";
    Class bbiCls = objc_getClass("UIBarButtonItem");
    UIBarButtonItem* done = ((UIBarButtonItem*(*)(id, SEL, id, long, id, SEL))objc_msgSend)(
        [bbiCls alloc], SEL_("initWithTitle:style:target:action:"), @"Готово", 2, sBootstrap, SEL_("vgCloseAdmin:"));
    tvc.navigationItem.rightBarButtonItem = done;

    sAdminTable = (UITableView*)[tvc valueForKey:@"tableView"];

    Class navCls = objc_getClass("UINavigationController");
    UIViewController* nav = ((UIViewController*(*)(id, SEL, id))objc_msgSend)([navCls alloc], SEL_("initWithRootViewController:"), tvc);
    sAdminVC = nav;
    [top presentViewController:nav animated:VGYES completion:nil];
}

// ------------------------------------------------------------------ bootstrap & таймер
static int sTickCount = 0;

static void VGScanVisibleViewsForSettings(UIView* root) {
    if (!root) return;
    NSMutableArray* stack = [NSMutableArray arrayWithObject:root];
    int visited = 0;
    while ([stack count] > 0 && visited++ < 2000) {
        UIView* v = [stack lastObject];
        [stack removeLastObject];
        if (v.window && v.bounds.size.width > 200.0 && VGNodeClassIs(v, "PeerInfoScreenNode")) {
            VGSetupSettingsCardOnView(v);
            return;
        }
        for (UIView* sub in v.subviews) if (sub) [stack addObject:sub];
    }
}

static void vgTickImp(id self, SEL _cmd, id timer) {
    (void)self; (void)_cmd; (void)timer;
    @try {
        sTickCount++;
        if (!sAdmin && (sTickCount % 3 == 1)) VGRescanAdmin();
        if (sTickCount % 300 == 1) VGFetchFromGitHub(VGNO);
        UIWindow* w = VGKeyWindow();
        if (!w || !w.rootViewController) return;
        if (sAdmin) VGScanVisibleViewsForSettings(w);
        if (objc_getAssociatedObject(w, kTrigKey)) return;
        VGClass tapCls = objc_getClass("UITapGestureRecognizer");
        VGClass lpCls = objc_getClass("UILongPressGestureRecognizer");
        if (!tapCls || !lpCls) return;
        id tap = ((id(*)(VGClass, SEL))objc_msgSend)(tapCls, SEL_("alloc"));
        tap = ((id(*)(id, SEL, id, SEL))objc_msgSend)(tap, SEL_("initWithTarget:action:"), self, SEL_("vgGesture:"));
        ((void(*)(id, SEL, long))objc_msgSend)(tap, SEL_("setNumberOfTapsRequired:"), 3);
        ((void(*)(id, SEL, unsigned long))objc_msgSend)(tap, SEL_("setNumberOfTouchesRequired:"), 2);
        [w addGestureRecognizer:tap];
        id lp = ((id(*)(VGClass, SEL))objc_msgSend)(lpCls, SEL_("alloc"));
        lp = ((id(*)(id, SEL, id, SEL))objc_msgSend)(lp, SEL_("initWithTarget:action:"), self, SEL_("vgGesture:"));
        ((void(*)(id, SEL, VGCGFloat))objc_msgSend)(lp, SEL_("setMinimumDuration:"), 0.8);
        ((void(*)(id, SEL, unsigned long))objc_msgSend)(lp, SEL_("setNumberOfTouchesRequired:"), 3);
        ((void(*)(id, SEL, VGBOOL))objc_msgSend)(lp, SEL_("setCancelsTouchesInView:"), VGNO);
        [w addGestureRecognizer:lp];
        objc_setAssociatedObject(w, kTrigKey, tap, VG_ASSOC_RETAIN);
    } @catch (id e) {}
}

static void vgGestureImp(id self, SEL _cmd, UIGestureRecognizer* gr) {
    (void)self; (void)_cmd;
    if (!sAdmin) return;
    VGClass lpCls = objc_getClass("UILongPressGestureRecognizer");
    if (lpCls && [gr isKindOfClass:lpCls] && gr.state != 1) return;
    @try { VGPresentPanel(); } @catch (id e) {}
}

static void vgBarTapImp(id self, SEL _cmd, id btn) {
    (void)self; (void)_cmd;
    if (!sAdmin) return;
    @try { VGPresentPanel(); } @catch (id e) {}
}

// ------------------------------------------------------------------ установка
static VGIMP VGHookOwn(const char* clsName, const char* selName, void* replacement, const char* types) {
    VGClass c = objc_getClass(clsName);
    if (!c) return NULL;
    SEL sel = SEL_(selName);
    if (class_addMethod(c, sel, replacement, types)) {
        VGMethod superM = class_getInstanceMethod(class_getSuperclass(c), sel);
        return superM ? method_getImplementation(superM) : NULL;
    }
    VGMethod m = class_getInstanceMethod(c, sel);
    if (!m) return NULL;
    void* orig = method_getImplementation(m);
    method_setImplementation(m, replacement);
    return orig;
}

static void VGInstall(void) {
    @autoreleasepool {
        VGReloadNames();
        VGRescanAdmin();
        sAvatarBadges = [NSMutableArray array];
        sAllAvatars = [VGD() boolForKey:kAllKey] ? VGYES : VGNO;

        VGClass bootCls = objc_allocateClassPair(objc_getClass("NSObject"), "VGBootstrap", 0);
        if (bootCls) {
            objc_registerClassPair(bootCls);
            class_addMethod(bootCls, SEL_("vgTick:"), (VGIMP)vgTickImp, "v@:@");
            class_addMethod(bootCls, SEL_("vgGesture:"), (VGIMP)vgGestureImp, "v@:@");
            class_addMethod(bootCls, SEL_("vgBarTap:"), (VGIMP)vgBarTapImp, "v@:@");
            class_addMethod(bootCls, SEL_("vgCloseAdmin:"), (VGIMP)vgCloseAdminPanel, "v@:@");
            id o = ((id(*)(VGClass, SEL))objc_msgSend)(bootCls, SEL_("alloc"));
            sBootstrap = ((id(*)(id, SEL))objc_msgSend)(o, SEL_("init"));
            if (sBootstrap) {
                [NSTimer scheduledTimerWithTimeInterval:1.0 target:sBootstrap selector:SEL_("vgTick:") userInfo:nil repeats:VGYES];
            }
        }

        @try {
            oChatTitle     = VGHookOwn("_TtC13ChatTitleView13ChatTitleView", "layoutSubviews", (void*)vgChatTitleLayout, "v@:");
            oNavTitle      = VGHookOwn("_TtC13ChatTitleView26ChatNavigationBarTitleView", "layoutSubviews", (void*)vgNavTitleLayout, "v@:");
            oRowLayout     = VGHookOwn("_TtC16ItemListPeerItem20ItemListPeerItemNode", "layout", (void*)vgRowLayout, "v@:");
            oRowSetLabel   = VGHookOwn("_TtC16ItemListPeerItem20ItemListPeerItemNode", "setAccessibilityLabel:", (void*)vgRowSetLabel, "v@:@");
            oChatListLayout   = VGHookOwn("_TtC10ChatListUI16ChatListItemNode", "layout", (void*)vgChatListLayout, "v@:");
            oChatListSetLabel = VGHookOwn("_TtC10ChatListUI16ChatListItemNode", "setAccessibilityLabel:", (void*)vgChatListSetLabel, "v@:@");
            oHeaderLayout     = VGHookOwn("_TtC14PeerInfoScreen18PeerInfoHeaderNode", "layout", (void*)vgHeaderLayout, "v@:");
            oAvatar        = VGHookOwn("_TtC10AvatarNode10AvatarNode", "layout", (void*)vgAvatarLayout, "v@:");
            oScreenAppear  = VGHookOwn("_TtC14PeerInfoScreen18PeerInfoScreenImpl", "viewDidAppear:", (void*)vgScreenAppear, "v@:c");
        } @catch (id e) {}

        VGFetchFromGitHub(VGNO);
    }
}

__attribute__((constructor)) static void vibe_admin_init(void) {
    dispatch_async(VG_MAINQ, ^{
        VG_AFTER(3.0, ^{ VGInstall(); });
    });
}
