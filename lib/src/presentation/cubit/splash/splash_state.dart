part of 'splash_cubit.dart';

enum SplashStatus { loading, showOnboarding, showHome, failure }

class SplashState extends Equatable {
  const SplashState._(this.status);

  const SplashState.loading() : this._(SplashStatus.loading);
  const SplashState.showOnboarding()
      : this._(SplashStatus.showOnboarding);
  const SplashState.showHome() : this._(SplashStatus.showHome);
  const SplashState.failure() : this._(SplashStatus.failure);

  final SplashStatus status;

  @override
  List<Object?> get props => [status];
}


