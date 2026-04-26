import 'package:flutter/material.dart';

class MobileResponsive {
  // Mobile app screen size breakpoints (optimized for mobile devices)
  static const double mobileSmall = 320;   // iPhone SE, small Android phones
  static const double mobileMedium = 360;  // Android Large (360 x 800), standard Android
  static const double mobileLarge = 375;  // iPhone 12/13, medium phones
  static const double mobileExtraLarge = 414; // iPhone 12/13 Pro Max, large Android phones
  static const double tablet = 768;        // iPad, tablets

  // Get screen width
  static double getWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  // Get screen height
  static double getHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  // Check device type
  static bool isMobileSmall(BuildContext context) => getWidth(context) < mobileMedium;
  static bool isMobileMedium(BuildContext context) => getWidth(context) >= mobileMedium && getWidth(context) < mobileLarge;
  static bool isMobileLarge(BuildContext context) => getWidth(context) >= mobileLarge && getWidth(context) < mobileExtraLarge;
  static bool isMobileExtraLarge(BuildContext context) => getWidth(context) >= mobileExtraLarge && getWidth(context) < tablet;
  static bool isTablet(BuildContext context) => getWidth(context) >= tablet;
  
  
  // Mobile-optimized font sizes
  static double getMobileFontSize(BuildContext context, double baseSize) {
    if (isMobileSmall(context)) {
      return baseSize * 0.85;  // Smaller phones get slightly smaller text
    } else if (isMobileMedium(context)) {
      return baseSize * 0.95;  // Standard phones get slightly smaller text
    } else if (isMobileLarge(context)) {
      return baseSize;         // Large phones get base size
    } else if (isMobileExtraLarge(context)) {
      return baseSize * 1.05;  // Extra large phones get slightly larger text
    } else {
      return baseSize * 1.1;   // Tablets get larger text
    }
  }

  // Mobile-optimized spacing
  static double getMobileSpacing(BuildContext context, double baseSpacing) {
    if (isMobileSmall(context)) {
      return baseSpacing * 0.7;  // Less spacing on small phones
    } else if (isMobileMedium(context)) {
      return baseSpacing * 0.85; // Slightly less spacing on medium phones
    } else if (isMobileLarge(context)) {
      return baseSpacing * 0.95; // Slightly less spacing on large phones
    } else if (isMobileExtraLarge(context)) {
      return baseSpacing;        // Standard spacing on extra large phones
    } else {
      return baseSpacing * 1.1;  // More spacing on tablets
    }
  }

  // Mobile-optimized padding
  static double getMobilePadding(BuildContext context, double basePadding) {
    if (isMobileSmall(context)) {
      return basePadding * 0.8;  // Less padding on small phones
    } else if (isMobileMedium(context)) {
      return basePadding * 0.9;  // Slightly less padding on medium phones
    } else if (isMobileLarge(context)) {
      return basePadding;        // Standard padding on large phones
    } else if (isMobileExtraLarge(context)) {
      return basePadding * 1.1;  // More padding on extra large phones
    } else {
      return basePadding * 1.3;  // More padding on tablets
    }
  }

  // Mobile-optimized button height
  static double getMobileButtonHeight(BuildContext context, {double baseHeight = 48}) {
    if (isMobileSmall(context)) {
      return baseHeight * 0.9;  // Slightly shorter buttons on small phones
    } else if (isMobileMedium(context)) {
      return baseHeight * 0.95; // Slightly shorter buttons on medium phones
    } else if (isMobileLarge(context)) {
      return baseHeight;        // Standard button height on large phones
    } else if (isMobileExtraLarge(context)) {
      return baseHeight * 1.05; // Slightly taller buttons on extra large phones
    } else {
      return baseHeight * 1.1;  // Taller buttons on tablets
    }
  }

  // Mobile-optimized icon size
  static double getMobileIconSize(BuildContext context, double baseSize) {
    if (isMobileSmall(context)) {
      return baseSize * 0.8;  // Smaller icons on small phones
    } else if (isMobileMedium(context)) {
      return baseSize * 0.9;  // Slightly smaller icons on medium phones
    } else if (isMobileLarge(context)) {
      return baseSize;        // Standard icon size on large phones
    } else if (isMobileExtraLarge(context)) {
      return baseSize * 1.1;  // Slightly larger icons on extra large phones
    } else {
      return baseSize * 1.2;  // Larger icons on tablets
    }
  }

  // Mobile-optimized border radius
  static double getMobileBorderRadius(BuildContext context, double baseRadius) {
    if (isMobileSmall(context)) {
      return baseRadius * 0.8;  // Smaller radius on small phones
    } else if (isMobileMedium(context)) {
      return baseRadius * 0.9;  // Slightly smaller radius on medium phones
    } else if (isMobileLarge(context)) {
      return baseRadius;        // Standard radius on large phones
    } else if (isMobileExtraLarge(context)) {
      return baseRadius * 1.1;  // Slightly larger radius on extra large phones
    } else {
      return baseRadius * 1.2;  // Larger radius on tablets
    }
  }

  // Auto screen size detection
  static String getScreenType(BuildContext context) {
    double width = getWidth(context);
    double height = getHeight(context);
    
    if (width < 320) return 'Extra Small';
    if (width >= 320 && width < 375) return 'Small';
    if (width >= 375 && width < 414) return 'Large';
    if (width >= 414 && width < 480) return 'Extra Large';
    if (width >= 480) return 'Tablet';
    return 'Unknown';
  }

  // Auto-sizing based on screen type
  static double getAutoSize(BuildContext context, double baseSize) {
    String screenType = getScreenType(context);
    
    switch (screenType) {
      case 'Extra Small':
        return baseSize * 0.75;
      case 'Small':
        return baseSize * 0.85;
      case 'Medium':
        return baseSize * 0.95;
      case 'Large':
        return baseSize * 1.0;
      case 'Extra Large':
        return baseSize * 1.05;
      case 'Tablet':
        return baseSize * 1.15;
      default:
        return baseSize;
    }
  }

  // Auto-spacing based on screen type
  static double getAutoSpacing(BuildContext context, double baseSpacing) {
    String screenType = getScreenType(context);
    
    switch (screenType) {
      case 'Extra Small':
        return baseSpacing * 0.6;
      case 'Small':
        return baseSpacing * 0.7;
      case 'Medium':
        return baseSpacing * 0.8;
      case 'Large':
        return baseSpacing * 0.9;
      case 'Extra Large':
        return baseSpacing * 0.95;
      case 'Tablet':
        return baseSpacing * 1.1;
      default:
        return baseSpacing;
    }
  }

  // Auto-padding based on screen type
  static double getAutoPadding(BuildContext context, double basePadding) {
    String screenType = getScreenType(context);
    
    switch (screenType) {
      case 'Extra Small':
        return basePadding * 0.7;
      case 'Small':
        return basePadding * 0.8;
      case 'Medium':
        return basePadding * 0.85;
      case 'Large':
        return basePadding * 0.9;
      case 'Extra Large':
        return basePadding * 0.95;
      case 'Tablet':
        return basePadding * 1.2;
      default:
        return basePadding;
    }
  }

  // Mobile-optimized grid columns
  static int getMobileGridColumns(BuildContext context) {
    if (isMobileSmall(context)) {
      return 1;  // Single column on small phones
    } else if (isMobileMedium(context)) {
      return 2;  // Two columns on medium phones
    } else if (isMobileLarge(context)) {
      return 2;  // Two columns on large phones
    } else if (isMobileExtraLarge(context)) {
      return 2;  // Two columns on extra large phones
    } else {
      return 3;  // Three columns on tablets
    }
  }

  // Mobile-optimized container width
  static double getMobileContainerWidth(BuildContext context) {
    double width = getWidth(context);
    if (isMobileSmall(context)) {
      return width * 0.95;  // Almost full width on small phones
    } else if (isMobileMedium(context)) {
      return width * 0.92;  // Slightly less than full width on medium phones
    } else if (isMobileLarge(context)) {
      return width * 0.9;   // 90% width on large phones
    } else if (isMobileExtraLarge(context)) {
      return width * 0.85;  // 85% width on extra large phones
    } else {
      return width * 0.8;   // 80% width on tablets
    }
  }

  // Mobile-optimized card height
  static double getMobileCardHeight(BuildContext context, double baseHeight) {
    double width = getWidth(context);
    if (isMobileSmall(context)) {
      return baseHeight * 0.8;  // Shorter cards on small phones
    } else if (isMobileMedium(context)) {
      return baseHeight * 0.9;  // Slightly shorter cards on medium phones
    } else if (isMobileLarge(context)) {
      return baseHeight;        // Standard card height on large phones
    } else if (isMobileExtraLarge(context)) {
      return baseHeight * 1.1;  // Slightly taller cards on extra large phones
    } else {
      return baseHeight * 1.2;  // Taller cards on tablets
    }
  }

  // Mobile-optimized aspect ratio
  static double getMobileAspectRatio(BuildContext context) {
    if (isMobileSmall(context)) {
      return 0.6;  // Tall cards on small phones
    } else if (isMobileMedium(context)) {
      return 0.7;  // Slightly tall cards on medium phones
    } else if (isMobileLarge(context)) {
      return 0.8;  // Standard aspect ratio on large phones
    } else if (isMobileExtraLarge(context)) {
      return 0.9;  // Wider cards on extra large phones
    } else {
      return 1.0;  // Square cards on tablets
    }
  }

  // Mobile-optimized list item height
  static double getMobileListItemHeight(BuildContext context, double baseHeight) {
    double width = getWidth(context);
    if (isMobileSmall(context)) {
      return baseHeight * 0.85;  // Shorter list items on small phones
    } else if (isMobileMedium(context)) {
      return baseHeight * 0.95;  // Slightly shorter list items on medium phones
    } else if (isMobileLarge(context)) {
      return baseHeight;        // Standard list item height on large phones
    } else if (isMobileExtraLarge(context)) {
      return baseHeight * 1.05; // Slightly taller list items on extra large phones
    } else {
      return baseHeight * 1.1;  // Taller list items on tablets
    }
  }

  // Get device type name
  static String getDeviceType(BuildContext context) {
    if (isMobileSmall(context)) return 'Mobile Small';
    if (isMobileMedium(context)) return 'Mobile Medium';
    if (isMobileLarge(context)) return 'Mobile Large';
    if (isMobileExtraLarge(context)) return 'Mobile Extra Large';
    if (isTablet(context)) return 'Tablet';
    return 'Unknown';
  }

  // Get safe area padding
  static EdgeInsets getMobileSafeArea(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return EdgeInsets.only(
      top: mediaQuery.padding.top,
      bottom: mediaQuery.padding.bottom,
      left: mediaQuery.padding.left,
      right: mediaQuery.padding.right,
    );
  }

  // Check if device has notch
  static bool hasNotch(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return mediaQuery.padding.top > 24; // Standard status bar is 24px
  }

  // Get keyboard height
  static double getKeyboardHeight(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return mediaQuery.viewInsets.bottom;
  }

  // Check if keyboard is visible
  static bool isKeyboardVisible(BuildContext context) {
    return getKeyboardHeight(context) > 0;
  }
}
