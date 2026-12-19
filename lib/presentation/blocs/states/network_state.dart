import 'package:equatable/equatable.dart';

enum NetworkStatus { unknown, online, offline }

class NetworkStatusState extends Equatable {
  final NetworkStatus status;

  const NetworkStatusState({this.status = NetworkStatus.unknown});

  const NetworkStatusState.unknown() : status = NetworkStatus.unknown;
  const NetworkStatusState.online() : status = NetworkStatus.online;
  const NetworkStatusState.offline() : status = NetworkStatus.offline;

  bool get isOnline => status == NetworkStatus.online;
  bool get isOffline => status == NetworkStatus.offline;
  bool get isUnknown => status == NetworkStatus.unknown;

  NetworkStatusState copyWith({NetworkStatus? status}) {
    return NetworkStatusState(status: status ?? this.status);
  }

  @override
  List<Object?> get props => [status];
}
