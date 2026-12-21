import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../config/app_controller/app_controller_bloc.dart';
import '../../modules/pages/settings/controller/settings_bloc.dart';
import '../funcations/format.dart';

class AmountText extends StatelessWidget {
  const AmountText(this.value, {super.key, this.style});
  final double value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final hidden = context.select<AppControllerBloc, bool>(
      (bloc) => bloc.state.hideAmounts,
    );
    final currency = context.select<SettingsBloc, String>(
      (bloc) => bloc.state.currency,
    );
    return Text(money(value, currency, hidden: hidden), style: style);
  }
}
