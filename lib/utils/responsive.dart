import 'package:flutter/material.dart';

class Responsive {
  // Breakpoint definitions for different screen sizes
  static const double mobileSmall = 320;  // iPhone SE
  static const double mobileMedium = 375; // iPhone 12/13
  static const double mobileLarge = 414;  // iPhone 12/13 Pro Max
  static const double tabletSmall = 600;  // Small tablets
  static const double tabletMedium = 768; // iPad
  static const double tabletLarge = 1024; // Large tablets
  static const double desktop = 1200;     // Desktop

  // Get screen width
  static double getWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  // Get screen height
  static double getHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  // Check if mobile
  static bool isMobile(BuildContext context) {
    return getWidth(context) < mobileLarge;
  }

  // Check if mobile small
  static bool isMobileSmall(BuildContext context) {
    return getWidth(context) < mobileMedium;
  }

  // Check if mobile medium
  static bool isMobileMedium(BuildContext context) {
    return getWidth(context) >= mobileMedium && getWidth(context) < mobileLarge;
  }

  // Check if mobile large
  static bool isMobileLarge(BuildContext context) {
    return getWidth(context) >= mobileLarge && getWidth(context) < tabletSmall;
  }

  // Check if tablet
  static bool isTablet(BuildContext context) {
    return getWidth(context) >= tabletSmall;
  }

  // Check if desktop
  static bool isDesktop(BuildContext context) {
    return getWidth(context) >= desktop;
  }

  // Get responsive font size
  static double getFontSize(BuildContext context, double baseSize) {
    double width = getWidth(context);
    if (width < mobileSmall) {
      return baseSize * 0.85;
    } else if (width < mobileMedium) {
      return baseSize * 0.9;
    } else if (width < mobileLarge) {
      return baseSize;
    } else if (width < tabletMedium) {
      return baseSize * 1.1;
    } else {
      return baseSize * 1.2;
    }
  }

  // Get responsive padding
  static double getPadding(BuildContext context, double basePadding) {
    double width = getWidth(context);
    if (width < mobileSmall) {
      return basePadding * 0.8;
    } else if (width < mobileMedium) {
      return basePadding * 0.9;
    } else if (width < mobileLarge) {
      return basePadding;
    } else if (width < tabletMedium) {
      return basePadding * 1.2;
    } else {
      return basePadding * 1.5;
    }
  }

  // Get responsive margin
  static double getMargin(BuildContext context, double baseMargin) {
    return getPadding(context, baseMargin);
  }

  // Get responsive spacing
  static double getSpacing(BuildContext context, double baseSpacing) {
    double width = getWidth(context);
    if (width < mobileSmall) {
      return baseSpacing * 0.7;
    } else if (width < mobileMedium) {
      return baseSpacing * 0.8;
    } else if (width < mobileLarge) {
      return baseSpacing;
    } else if (width < tabletMedium) {
      return baseSpacing * 1.1;
    } else {
      return baseSpacing * 1.3;
    }
  }

  // Get responsive container width
  static double getContainerWidth(BuildContext context, {double maxWidth = 1200}) {
    double width = getWidth(context);
    if (width > maxWidth) {
      return maxWidth;
    }
    return width;
  }

  // Get responsive button height
  static double getButtonHeight(BuildContext context, {double baseHeight = 50}) {
    double width = getWidth(context);
    if (width < mobileSmall) {
      return baseHeight * 0.9;
    } else if (width < mobileMedium) {
      return baseHeight * 0.95;
    } else if (width < mobileLarge) {
      return baseHeight;
    } else if (width < tabletMedium) {
      return baseHeight * 1.1;
    } else {
      return baseHeight * 1.2;
    }
  }

  // Get responsive icon size
  static double getIconSize(BuildContext context, double baseSize) {
    double width = getWidth(context);
    if (width < mobileSmall) {
      return baseSize * 0.8;
    } else if (width < mobileMedium) {
      return baseSize * 0.9;
    } else if (width < mobileLarge) {
      return baseSize;
    } else if (width < tabletMedium) {
      return baseSize * 1.1;
    } else {
      return baseSize * 1.2;
    }
  }

  // Get responsive border radius
  static double getBorderRadius(BuildContext context, double baseRadius) {
    double width = getWidth(context);
    if (width < mobileSmall) {
      return baseRadius * 0.8;
    } else if (width < mobileMedium) {
      return baseRadius * 0.9;
    } else if (width < mobileLarge) {
      return baseRadius;
    } else if (width < tabletMedium) {
      return baseRadius * 1.1;
    } else {
      return baseRadius * 1.2;
    }
  }

  // Get responsive grid columns
  static int getGridColumns(BuildContext context, {int maxColumns = 4}) {
    double width = getWidth(context);
    if (width < mobileSmall) {
      return 1;
    } else if (width < mobileMedium) {
      return 2;
    } else if (width < mobileLarge) {
      return 2;
    } else if (width < tabletMedium) {
      return 3;
    } else if (width < tabletLarge) {
      return maxColumns;
    } else {
      return maxColumns;
    }
  }

  // Get responsive item aspect ratio
  static double getItemAspectRatio(BuildContext context) {
    double width = getWidth(context);
    if (width < mobileSmall) {
      return 0.6;
    } else if (width < mobileMedium) {
      return 0.7;
    } else if (width < mobileLarge) {
      return 0.8;
    } else if (width < tabletMedium) {
      return 0.9;
    } else {
      return 1.0;
    }
  }
}
