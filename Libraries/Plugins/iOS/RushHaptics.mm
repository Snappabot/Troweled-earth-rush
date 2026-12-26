#import <UIKit/UIKit.h>
// v140: light / medium / heavy taps for Haptics.cs (iPhone 7+; silently ignored elsewhere).
extern "C" void RushHapticImpact(int style)
{
    static UIImpactFeedbackGenerator *gen[3];
    if (style < 0) style = 0; if (style > 2) style = 2;
    if (!gen[style]) gen[style] = [[UIImpactFeedbackGenerator alloc] initWithStyle:(style == 0 ? UIImpactFeedbackStyleLight : style == 1 ? UIImpactFeedbackStyleMedium : UIImpactFeedbackStyleHeavy)];
    [gen[style] impactOccurred];
    [gen[style] prepare];
}
