import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
import '../controller/sign_up_bloc.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpBloc, SignUpState>(
      listenWhen: (previous, current) =>
          current.notice.isNotEmpty && previous.notice != current.notice ||
          current.goBack && !previous.goBack,
      listener: (context, state) {
        if (state.notice.isNotEmpty) {
          AppToast(state.notice, isError: state.noticeError);
          context.read<SignUpBloc>().add(const SignUpNoticeConsumed());
        }
        if (state.goBack) RouterHandler.pop(context);
      },
      child: BlocBuilder<SignUpBloc, SignUpState>(
        builder: (context, state) {
          final bloc = context.read<SignUpBloc>();
          return Scaffold(
            appBar: AppBar(actions: const [LanguageButton()]),
            body: AuthLayout(
              formKey: bloc.formKey,
              children: [
                AppTextField(
                  controller: bloc.nameController,
                  label: AppStrings.fullName.trans,
                  prefixIcon: Icons.person_outline,
                  maxLength: 80,
                  textCapitalization: TextCapitalization.words,
                  autofillHints: const [AutofillHints.name],
                  textInputAction: TextInputAction.next,
                  validator: Validate.fullName,
                ),
                AppTextField(
                  controller: bloc.emailController,
                  label: AppStrings.email.trans,
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  textInputAction: TextInputAction.next,
                  ltr: true,
                  validator: Validate.email,
                ),
                AppTextField(
                  controller: bloc.passwordController,
                  label: AppStrings.password.trans,
                  prefixIcon: Icons.lock_outline,
                  obscureText: state.obscure,
                  ltr: true,
                  autofillHints: const [AutofillHints.newPassword],
                  textInputAction: TextInputAction.next,
                  suffixIcon: state.obscure
                      ? Icons.visibility
                      : Icons.visibility_off,
                  suffixTooltip: state.obscure
                      ? AppStrings.showPassword.trans
                      : AppStrings.hidePassword.trans,
                  onTapSuffixIcon: () => bloc.add(const SignUpObscureToggled()),
                  validator: Validate.newPassword,
                ),
                AppTextField(
                  controller: bloc.confirmController,
                  label: AppStrings.confirmPassword.trans,
                  prefixIcon: Icons.lock_outline,
                  obscureText: state.confirmObscure,
                  ltr: true,
                  autofillHints: const [AutofillHints.newPassword],
                  textInputAction: TextInputAction.done,
                  suffixIcon: state.confirmObscure
                      ? Icons.visibility
                      : Icons.visibility_off,
                  suffixTooltip: state.confirmObscure
                      ? AppStrings.showPassword.trans
                      : AppStrings.hidePassword.trans,
                  onTapSuffixIcon: () =>
                      bloc.add(const SignUpObscureConfirmToggled()),

                  validator: (v) =>
                      Validate.confirmPassword(v, bloc.passwordController.text),
                  onSubmitted: (_) =>
                      bloc.add(SignUpSubmitted(locale(context).languageCode)),
                ),
                const SizedBox(height: 16),
                AppButton(
                  text: AppStrings.createAccount.trans,
                  isLoading: state.status == RequestStatus.loading,
                  onTap: () =>
                      bloc.add(SignUpSubmitted(locale(context).languageCode)),
                ),
                TextButton(
                  onPressed: () => RouterHandler.pop(context),
                  child: Text(AppStrings.haveAccount.trans),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
