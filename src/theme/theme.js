/**
 * Official Scamora Theme Configuration
 * Domain: Legal Awareness
 */

export const colors = {
  midnightBlack: '#05090D',
  deepNavy: '#061B2B',
  emeraldGreen: '#00C98B',
  electricBlue: '#087BC2',
  neonCyan: '#19D9F2',
  skyBlue: '#69CFFF',
  white: '#FFFFFF',
  warningYellow: '#FFD54F',
  dangerRed: '#FF647C',

  // Semantic aliases
  background: '#05090D',
  surface: '#061B2B',
  surfaceElevated: '#0B253A',
  borderSubtle: '#133854',
  primary: '#19D9F2',
  secondary: '#00C98B',
  accent: '#087BC2',
  info: '#69CFFF',
  warning: '#FFD54F',
  danger: '#FF647C',
  textPrimary: '#FFFFFF',
  textSecondary: '#B3D4E8',
  textMuted: '#7FA3BC',
};

export const typography = {
  displayLarge: {
    fontSize: 32,
    fontWeight: '700',
    lineHeight: 40,
    letterSpacing: -0.5,
    color: colors.white,
  },
  displayMedium: {
    fontSize: 28,
    fontWeight: '700',
    lineHeight: 35,
    letterSpacing: -0.3,
    color: colors.white,
  },
  headlineLarge: {
    fontSize: 24,
    fontWeight: '700',
    lineHeight: 31,
    letterSpacing: -0.2,
    color: colors.white,
  },
  headlineMedium: {
    fontSize: 20,
    fontWeight: '600',
    lineHeight: 27,
    color: colors.white,
  },
  titleLarge: {
    fontSize: 18,
    fontWeight: '600',
    lineHeight: 25,
    color: colors.white,
  },
  titleMedium: {
    fontSize: 16,
    fontWeight: '600',
    lineHeight: 22,
    color: colors.white,
  },
  bodyLarge: {
    fontSize: 16,
    fontWeight: '400',
    lineHeight: 24,
    color: colors.white,
  },
  bodyMedium: {
    fontSize: 14,
    fontWeight: '400',
    lineHeight: 21,
    color: colors.textSecondary,
  },
  bodySmall: {
    fontSize: 12,
    fontWeight: '400',
    lineHeight: 17,
    color: colors.textMuted,
  },
  labelLarge: {
    fontSize: 14,
    fontWeight: '600',
    lineHeight: 17,
    letterSpacing: 0.4,
    color: colors.white,
  },
  labelMedium: {
    fontSize: 12,
    fontWeight: '600',
    lineHeight: 14,
    letterSpacing: 0.5,
    color: colors.skyBlue,
  },
};

export const spacing = {
  xs: 4,
  sm: 8,
  md: 16,
  lg: 24,
  xl: 32,
  xxl: 48,
};

export const borderRadius = {
  xs: 4,
  sm: 8,
  md: 12,
  lg: 16,
  xl: 24,
  full: 999,
};

export const shadows = {
  sm: {
    shadowColor: '#000000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.25,
    shadowRadius: 6,
    elevation: 2,
  },
  md: {
    shadowColor: '#000000',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.35,
    shadowRadius: 12,
    elevation: 5,
  },
  lg: {
    shadowColor: '#000000',
    shadowOffset: { width: 0, height: 8 },
    shadowOpacity: 0.45,
    shadowRadius: 24,
    elevation: 10,
  },
  cyanGlow: {
    shadowColor: '#19D9F2',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.25,
    shadowRadius: 16,
    elevation: 6,
  },
  emeraldGlow: {
    shadowColor: '#00C98B',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.25,
    shadowRadius: 16,
    elevation: 6,
  },
};

export const theme = {
  colors,
  typography,
  spacing,
  borderRadius,
  shadows,
};

export default theme;
