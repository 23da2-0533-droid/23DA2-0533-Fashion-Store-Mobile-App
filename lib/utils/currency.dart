import 'package:intl/intl.dart';

/// Display conversion rate for the app (USD -> LKR).
///
/// Lower this value to make **all** LKR amounts smaller.
const double usdToLkrRate = 120.0;

num lkrFromUsd(num usd) => usd * usdToLkrRate;

int _roundToStep(num value, int step) {
  if (step <= 0) return value.round();
  return ((value / step).round() * step).toInt();
}

/// Make prices look "normal" for Sri Lanka (no weird exact conversions).
///
/// Examples of typical steps:
/// - 1,500 / 2,000
/// - 10,000 / 15,000
int roundLkrPrice(num amountLkr) {
  final v = amountLkr.toDouble();

  if (v <= 0) return 0;

  // Round to clean Sri Lankan amounts (avoid weird exact conversions).
  final int rounded = switch (v) {
    < 1000 => _roundToStep(v, 10),      // 990, 1,000 ...
    < 10000 => _roundToStep(v, 50),     // 9,950, 10,000 ...
    < 50000 => _roundToStep(v, 500),    // 10,000 / 15,000 / 20,000 ...
    _ => _roundToStep(v, 1000),         // 60,000 / 70,000 / 80,000 ...
  };

  return rounded;
}

String formatLkr(
  num amountLkr, {
  int decimalDigits = 2,
}) {
  final f = NumberFormat.currency(
    locale: 'en_LK',
    symbol: 'LKR ',
    decimalDigits: decimalDigits,
  );
  return f.format(amountLkr);
}

String formatLkrFromUsd(
  num amountUsd, {
  int decimalDigits = 2,
  bool roundForDisplay = true,
}) {
  final lkr = lkrFromUsd(amountUsd);
  return formatLkr(
    roundForDisplay ? roundLkrPrice(lkr) : lkr,
    decimalDigits: decimalDigits,
  );
}
