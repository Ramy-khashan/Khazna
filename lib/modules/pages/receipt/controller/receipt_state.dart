part of 'receipt_bloc.dart';

class ReceiptState extends Equatable {
  const ReceiptState({
    this.bytes,
    this.pdfUrl = '',
    this.error = AppStrings.errReceipt,
    this.status = RequestStatus.loading,
  });

  final Uint8List? bytes;
  final String pdfUrl;
  final String error;
  final RequestStatus status;

  ReceiptState copyWith({
    Uint8List? bytes,
    String? pdfUrl,
    String? error,
    RequestStatus? status,
  }) {
    return ReceiptState(
      bytes: bytes ?? this.bytes,
      pdfUrl: pdfUrl ?? this.pdfUrl,
      error: error ?? this.error,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [identityHashCode(bytes), pdfUrl, error, status];
}
