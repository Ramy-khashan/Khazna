import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/expenses_repository.dart';

part 'receipt_event.dart';
part 'receipt_state.dart';

class ReceiptBloc extends Bloc<ReceiptEvent, ReceiptState> {
  ReceiptBloc(this.path, this._repo) : super(const ReceiptState()) {
    on<ReceiptStarted>(_onStarted);
  }

  final String path;
  final ExpensesRepository _repo;

  bool get isPdf => path.toLowerCase().endsWith('.pdf');

  Future<void> _onStarted(
    ReceiptStarted event,
    Emitter<ReceiptState> emit,
  ) async {
    try {
      if (isPdf) {
        emit(
          state.copyWith(
            pdfUrl: await _repo.receiptUrl(path),
            status: RequestStatus.success,
          ),
        );
      } else {
        emit(
          state.copyWith(
            bytes: await _repo.receiptBytes(path),
            status: RequestStatus.success,
          ),
        );
      }
    } on ApiException catch (error) {
      emit(state.copyWith(status: RequestStatus.failed, error: error.message));
    }
  }
}
