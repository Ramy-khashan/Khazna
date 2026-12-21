import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_textfield.dart';
import '../../../../core/components/auth_header.dart';
import '../../../../core/components/auth_layout.dart';
import '../../../../core/components/language_button.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/common_fun.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../../../../core/funcations/validate.dart';
import '../controller/forget_password_bloc.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgetPasswordBloc, ForgetPasswordState>(
      listenWhen: (previous, current) => current.goBack && !previous.goBack,
      listener: (context, state) {
        AppToast(state.notice);
        RouterHandler.pop(context);
      },
      child: BlocBuilder<ForgetPasswordBloc, ForgetPasswordState>(
        builder: (context, state) {
          final bloc = context.read<ForgetPasswordBloc>();
          return Scaffold(
            appBar: AppBar(actions: const [LanguageButton()]),
            body: AuthLayout(
              formKey: bloc.formKey,
              header: const AuthHeader(
                icon: PhosphorIconsRegular.lockKey,
                subtitle: AppStrings.forgotPassword,
              ),
              children: [
                AppTextField(
                  controller: bloc.emailController,
                  label: AppStrings.email.trans,
                  prefixIcon: PhosphorIconsRegular.envelopeSimple,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  autofocus: true,
                  ltr: true,
                  validator: Validate.email,
                  onSubmitted: (_) => bloc.add(const ForgetPasswordSubmitted()),
                ),
                const SizedBox(height: 16),
                AppButton(
                  text: AppStrings.sendResetLink.trans,
                  isLoading: state.status == RequestStatus.loading,
                  onTap: () => bloc.add(const ForgetPasswordSubmitted()),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
