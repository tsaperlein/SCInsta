#import "../../Utils.h"

// Suppress Instagram NUX prompts, hints, and tooltips across chats, reels, reactions, saving, and navigation.

%hook IGNUXManager
- (_Bool)presentNuxIfAllowedUsingKey:(id)arg1
                           maxCount:(id)arg2
        automaticallyIncrementCount:(id)arg3
                   eligibilityBlock:(id)arg4
                  presentationBlock:(id)arg5 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (_Bool)presentNuxIfAllowedUsingViewModel:(id)arg1
                                 maxCount:(id)arg2
                         eligibilityBlock:(id)arg3
                        presentationBlock:(id)arg4 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (_Bool)presentNuxIfAllowedUsingViewModel:(id)arg1
                                 maxCount:(id)arg2
              automaticallyIncrementCount:(id)arg3
                         eligibilityBlock:(id)arg4
                        presentationBlock:(id)arg5 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}
%end

%hook IGDirectNUXManager
- (_Bool)canShowNUXWithDisplayInfo:(id)arg1 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (_Bool)canDisplayNUXOfTypeSinceColdStart:(long long)arg1 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (_Bool)canDisplayNUXOfType:(long long)arg1 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (_Bool)canDisplayNUXBasedOnLastSeenTimeOfType:(long long)arg1 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (_Bool)hasSeenNUXOfType:(long long)arg1 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return YES;
    }
    return %orig;
}

- (_Bool)nuxWithKeyIsCompleted:(id)arg1 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return YES;
    }
    return %orig;
}

- (_Bool)canShowNUXBasedOnLastTimestampForKey:(id)arg1 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (_Bool)canShowNUXBasedOnLastTimestampForKey:(id)arg1 withMinimumImpressionTimeInterval:(double)arg2 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (_Bool)canShowNUXBasedOnLastTimestampForKey:(id)arg1 minimumImpressionTimeInterval:(double)arg2 igUserDefaults:(id)arg3 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (_Bool)canShowNUXBasedOnTimestampForKey:(id)arg1 withMaximumImpressionTimeLimit:(double)arg2 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}
%end

%hook IGDirectThreadViewControllerTooltipManager
- (_Bool)_shouldShowBanner {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (void)displayCreatorAIEmbodimentTooltipIfNeededWithAnchorView:(id)arg1 offset:(struct CGPoint)arg2 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return;
    }
    %orig;
}

- (void)displaySilverstoneBannerNuxWithAnchorView:(id)arg1
                             navigationController:(id)arg2
                                  analyticsLogger:(id)arg3
                                        tapAction:(id)arg4 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return;
    }
    %orig;
}

- (void)_displayKindnessReminderNuxIfNeededWithAnchorView:(id)arg1
                                 isDiscoverableChatThread:(_Bool)arg2
                                          analyticsLogger:(id)arg3 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return;
    }
    %orig;
}

- (void)_showBroadcastChannelRepliesBottomSheetUpsellNUXIfNecessaryWithNavigationController:(id)arg1
                                                                                messageCell:(id)arg2
                                                                                 entryPoint:(unsigned long long)arg3 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return;
    }
    %orig;
}
%end

%hook _TtC18IGSundialFastReels28IGSundialFastReelsNuxManager
- (_Bool)canNuxBeShownWithSessionUserDefaults:(id)arg1 launcherSet:(id)arg2 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (_Bool)showNuxInViewIfNeeded:(id)arg1 sessionUserDefaults:(id)arg2 launcherSet:(id)arg3 completion:(id)arg4 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}
%end

%hook _TtC36IGSundialShareSheetTooltipController36IGSundialShareSheetTooltipController
- (_Bool)presentTooltipOnSection:(id)arg1 collectionView:(id)arg2 tooltipProvider:(id)arg3 key:(id)arg4 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}
%end

%hook IGTabBarController
- (_Bool)canCurrentlyDisplayTabBarTooltipType:(long long)arg1 {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}

- (void)_updateIntroView {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return;
    }
    %orig;
}

- (void)_presentAccountSwitcherTooltipIfEligible {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return;
    }
    %orig;
}

- (void)_presentReelsSecondEducationNUXIfEligible {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return;
    }
    %orig;
}

- (void)_presentDirectEducationNuxIfReelsSecondOptedIn {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return;
    }
    %orig;
}

- (void)_presentHomecomingEarlyAccessNuxIfEligible {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return;
    }
    %orig;
}

- (void)_showFollowingTabTooltipIfNeeded {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return;
    }
    %orig;
}
%end

%hook IGTabBarTooltipPresentationManager
- (_Bool)_canDisplayTapToScrollTooltip {
    if ([SCIUtils getBoolPref:@"hide_hints"]) {
        return NO;
    }
    return %orig;
}
%end
