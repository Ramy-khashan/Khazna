import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/router/app_router_key.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_textfield.dart';
import '../../../../core/components/auth_layout.dart';
import '../../../../core/components/language_button.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/common_fun.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../../../../core/funcations/validate.dart';
import '../controller/sign_in_bloc.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignInBloc, SignInState>(
      listenWhen: (previous, current) =>
          current.notice.isNotEmpty && previous.notice != current.notice,
      listener: (context, state) {
        AppToast(state.notice, isError: state.noticeError);
        context.read<SignInBloc>().add(const SignInNoticeConsumed());
      },
      child: BlocBuilder<SignInBloc, SignInState>(
        builder: (context, state) {
          final bloc = context.read<SignInBloc>();
          return Scaffold(
            appBar: AppBar(actions: const [LanguageButton()]),
            body: AuthLayout(
              formKey: bloc.formKey,
              children: [
                AppTextField(
                  controller: bloc.emailController,
                  label: AppStrings.email.trans,
                  prefixIcon: PhosphorIconsRegular.envelopeSimple,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  ltr: true,
                  validator: Validate.email,
                ),
                AppTextField(
                  controller: bloc.passwordController,
                  label: AppStrings.password.trans,
                  prefixIcon: PhosphorIconsRegular.lock,
                  obscureText: state.obscure,
                  ltr: true,
                  autofillHints: const [AutofillHints.password],
                  suffixIcon: state.obscure
                      ? PhosphorIconsRegular.eye
                      : PhosphorIconsRegular.eyeSlash,
                  suffixTooltip: state.obscure
                      ? AppStrings.showPassword.trans
                      : AppStrings.hidePassword.trans,
                  onTapSuffixIcon: () => bloc.add(const SignInObscureToggled()),
                  validator: Validate.password,
                  onSubmitted: (_) => bloc.add(const SignInSubmitted()),
                ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton(
                    onPressed: () => RouterHandler.navigate(
                      context,
                      AppRouterKeys.forgetPassword,
                    ),
                    child: Text(AppStrings.forgotPassword.trans),
                  ),
                ),
                if (state.needsConfirmation)
                  OutlinedButton.icon(
                    onPressed: () => bloc.add(const SignInResendRequested()),
                    icon: const Icon(PhosphorIconsRegular.envelopeOpen),
                    label: Text(AppStrings.resend.trans),
                  ),
                const SizedBox(height: 16),
                AppButton(
                  text: AppStrings.signIn.trans,
                  isLoading: state.status == RequestStatus.loading,
                  onTap: () => bloc.add(const SignInSubmitted()),
                ),
                TextButton(
                  onPressed: () =>
                      RouterHandler.navigate(context, AppRouterKeys.register),
                  child: Text(AppStrings.noAccount.trans),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
