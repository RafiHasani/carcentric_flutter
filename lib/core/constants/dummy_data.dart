import 'package:fpdart/fpdart.dart';

final List<CarCompany> carCompanies = [
  const CarCompany(title: 'All', logoPath: 'assets/logos/tesla.png'),
  const CarCompany(title: 'Tesla', logoPath: 'assets/logos/tesla.png'),
  const CarCompany(title: 'BMW', logoPath: 'assets/logos/bmw.png'),
  const CarCompany(
    title: 'Mercedes-Benz',
    logoPath: 'assets/logos/mercedes.png',
  ),
  const CarCompany(title: 'Toyota', logoPath: 'assets/logos/toyota.png'),
  const CarCompany(title: 'Audi', logoPath: 'assets/logos/audi.png'),
  const CarCompany(title: 'Porsche', logoPath: 'assets/logos/porsche.png'),
  const CarCompany(title: 'Ford', logoPath: 'assets/logos/ford.png'),
  const CarCompany(title: 'Honda', logoPath: 'assets/logos/honda.png'),
  const CarCompany(title: 'Hyundai', logoPath: 'assets/logos/hyundai.png'),
  const CarCompany(title: 'Lexus', logoPath: 'assets/logos/lexus.png'),
  const CarCompany(title: 'Nissan', logoPath: 'assets/logos/nissan.png'),
  const CarCompany(
    title: 'Volkswagen',
    logoPath: 'assets/logos/volkswagen.png',
  ),
  const CarCompany(title: 'Ferrari', logoPath: 'assets/logos/ferrari.png'),
  const CarCompany(
    title: 'Lamborghini',
    logoPath: 'assets/logos/lamborghini.png',
  ),
  const CarCompany(title: 'Chevrolet', logoPath: 'assets/logos/chevrolet.png'),
];

class CarCompany {
  final String title;
  final String logoPath; // Path to your asset

  const CarCompany({required this.title, required this.logoPath});
}
