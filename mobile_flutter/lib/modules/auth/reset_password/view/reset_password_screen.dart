import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_textfield.dart';
import '../../../../core/components/auth_header.dart';
import '../../../../core/components/auth_layout.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/common_fun.dart';
import '../../../../core/funcations/translation.dart';
import '../../../../core/funcations/validate.dart';
import '../controller/reset_password_bloc.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ResetPasswordBloc, ResetPasswordState>(
      listenWhen: (previous, current) =>
          current.notice.isNotEmpty && previous.notice != current.notice,
      listener: (context, state) {
        AppToast(state.notice, isError: state.noticeError);
        context.read<ResetPasswordBloc>().add(
          const ResetPasswordNoticeConsumed(),
        );
      },
      child: BlocBuilder<ResetPasswordBloc, ResetPasswordState>(
        builder: (context, state) {
          final bloc = context.read<ResetPasswordBloc>();
          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              actions: [
                TextButton(
                  onPressed: () => bloc.add(const ResetPasswordCancelled()),
                  child: Text(AppStrings.cancel.trans),
                ),
              ],
            ),
            body: AuthLayout(
              formKey: bloc.formKey,
              header: const AuthHeader(
                icon: PhosphorIconsRegular.key,
                subtitle: AppStrings.setNewPassword,
              ),
              children: [
                AppTextField(
                  controller: bloc.passwordController,
                  label: AppStrings.newPassword.trans,
                  prefixIcon: PhosphorIconsRegular.lock,
                  obscureText: true,
                  autofocus: true,
                  ltr: true,
                  autofillHints: const [AutofillHints.newPassword],
                  validator: Validate.newPassword,
                ),
                AppTextField(
                  controller: bloc.confirmController,
                  label: AppStrings.confirmPassword.trans,
                  prefixIcon: PhosphorIconsRegular.lock,
                  obscureText: true,
                  ltr: true,
                  validator: (v) =>
                      Validate.confirmPassword(v, bloc.passwordController.text),
                  onSubmitted: (_) => bloc.add(const ResetPasswordSubmitted()),
                ),
                const SizedBox(height: 16),
                AppButton(
                  text: AppStrings.save.trans,
                  isLoading: state.status == RequestStatus.loading,
                  onTap: () => bloc.add(const ResetPasswordSubmitted()),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
