enum SalonRole {
  owner('owner', 'Owner'),
  manager('manager', 'Manager'),
  receptionist('receptionist', 'Receptionist'),
  staff('staff', 'Staff');

  const SalonRole(this.value, this.label);
  final String value;
  final String label;

  static SalonRole fromString(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    return SalonRole.values.firstWhere(
      (role) => role.value == normalized,
      orElse: () => SalonRole.staff,
    );
  }
}

enum AppointmentStatus {
  pending('pending', 'Pending'),
  confirmed('confirmed', 'Confirmed'),
  checkedIn('checked_in', 'Checked In'),
  inProgress('in_progress', 'In Progress'),
  completed('completed', 'Completed'),
  cancelled('cancelled', 'Cancelled'),
  noShow('no_show', 'No Show');

  const AppointmentStatus(this.value, this.label);
  final String value;
  final String label;

  static AppointmentStatus fromString(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    return AppointmentStatus.values.firstWhere(
      (status) => status.value == normalized,
      orElse: () => AppointmentStatus.pending,
    );
  }
}

enum InvoiceStatus {
  unpaid('unpaid', 'Unpaid'),
  partial('partial', 'Partial'),
  paid('paid', 'Paid'),
  voided('void', 'Void');

  const InvoiceStatus(this.value, this.label);
  final String value;
  final String label;

  static InvoiceStatus fromString(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    return InvoiceStatus.values.firstWhere(
      (status) => status.value == normalized,
      orElse: () => InvoiceStatus.unpaid,
    );
  }
}

enum PaymentMethod {
  cash('cash', 'Cash'),
  esewa('esewa', 'eSewa'),
  khalti('khalti', 'Khalti'),
  fonepay('fonepay', 'Fonepay'),
  card('card', 'Card'),
  bankTransfer('bank_transfer', 'Bank Transfer');

  const PaymentMethod(this.value, this.label);
  final String value;
  final String label;

  static PaymentMethod fromString(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    return PaymentMethod.values.firstWhere(
      (method) => method.value == normalized,
      orElse: () => PaymentMethod.cash,
    );
  }
}
