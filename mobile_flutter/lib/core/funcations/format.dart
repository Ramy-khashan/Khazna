import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

final _money = NumberFormat('#,##0.##', 'en');

String money(double v, String currency, {bool hidden = false}) =>
    '\u2066${hidden ? '••••' : _money.format(v)} $currency\u2069';

String _lang(BuildContext c) => Localizations.localeOf(c).languageCode;

String monthLabel(BuildContext c, DateTime d) =>
    DateFormat.yMMMM(_lang(c)).format(d);
String shortMonth(BuildContext c, DateTime d) =>
    DateFormat.MMM(_lang(c)).format(d);
String dayLabel(BuildContext c, DateTime d) =>
    DateFormat('d MMM', _lang(c)).format(d);
String fullDate(BuildContext c, DateTime d) =>
    DateFormat('d MMMM y', _lang(c)).format(d);
