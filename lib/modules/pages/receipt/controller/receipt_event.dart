part of 'receipt_bloc.dart';

sealed class ReceiptEvent extends Equatable {
  const ReceiptEvent();
  @override
  List<Object?> get props => [];
}

final class ReceiptStarted extends ReceiptEvent {
  const ReceiptStarted();
}
