class OnboardingModel {
  final String image;
  final String title;
  final String description;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
  });
}

// List data halaman onboarding
List<OnboardingModel> onboardingPages = [
  OnboardingModel(
    image: 'assets/images/onboarding1.png',
    title: 'Pilah Sampah Mudah',
    description: 'Pilah sampah dari rumah dan dapatkan poin menarik setiap harinya.',
  ),
  OnboardingModel(
    image: 'assets/images/onboarding2.png',
    title: 'Jadwal Penjemputan',
    description: 'Atur waktu penjemputan sampah sesuai dengan waktu luangmu.',
  ),
  OnboardingModel(
    image: 'assets/images/onboarding3.png',
    title: 'Mulai Sekarang',
    description: 'Mari bersama-sama menjaga lingkungan demi masa depan yang bersih.',
  ),
];