import '../models/brand_model.dart';
import '../models/parfum_model.dart';

/// ======================
/// BRAND DATA
/// ======================
List<Brand> brands = [
  Brand(name: "HMNS", logo: "assets/images/brands/hmns.png"),
  Brand(name: "Saff & Co.", logo: "assets/images/brands/saffco.png"),
  Brand(name: "Mykonos", logo: "assets/images/brands/mykonos.png"),
  Brand(name: "Octarine", logo: "assets/images/brands/octarine.png"),
  Brand(name: "Kahf", logo: "assets/images/brands/kahf.png"),
];

/// ======================
/// PARFUM DATA
/// ======================
List<Parfum> parfums = [
  // HMNS
  Parfum(
    name: "Alpha",
    brand: "HMNS",
    price: 350000,
    stock: 10,
    image: "assets/images/parfums/hmns_alpha.png",
    description: "Fresh clean scent, cocok untuk daily use.",
  ),
  Parfum(
    name: "Orgasm",
    brand: "HMNS",
    price: 360000,
    stock: 5,
    image: "assets/images/parfums/hmns_orgasm.png",
    description: "Sweet warm fragrance dengan karakter unik.",
  ),

  // Kahf
  Parfum(
    name: "Leatherfield",
    brand: "Kahf",
    price: 250000,
    stock: 8,
    image: "assets/images/parfums/kahf_leatherfield.png",
    description: "Masculine leather scent dengan nuansa bold.",
  ),
  Parfum(
    name: "Santalscape",
    brand: "Kahf",
    price: 260000,
    stock: 6,
    image: "assets/images/parfums/kahf_santalscape.png",
    description: "Woody creamy dengan sentuhan santai.",
  ),

  // Mykonos
  Parfum(
    name: "Dark Secret",
    brand: "Mykonos",
    price: 280000,
    stock: 4,
    image: "assets/images/parfums/mykonos_darksecret.png",
    description: "Misterius dan elegan untuk malam hari.",
  ),
  Parfum(
    name: "Monaco Royale",
    brand: "Mykonos",
    price: 300000,
    stock: 7,
    image: "assets/images/parfums/mykonos_monacoroyale.png",
    description: "Luxury scent dengan vibes classy.",
  ),

  // Octarine
  Parfum(
    name: "Elixir Homme",
    brand: "Octarine",
    price: 400000,
    stock: 3,
    image: "assets/images/parfums/octarine_elixirhomme.png",
    description: "Strong masculine scent untuk confident look.",
  ),
  Parfum(
    name: "Elixir One",
    brand: "Octarine",
    price: 390000,
    stock: 2,
    image: "assets/images/parfums/octarine_elixirone.png",
    description: "Elegant dan versatile untuk berbagai acara.",
  ),

  // Saff & Co.
  Parfum(
    name: "Kieraha",
    brand: "Saff & Co.",
    price: 310000,
    stock: 5,
    image: "assets/images/parfums/saffco_kieraha.png",
    description: "Floral sweet dengan sentuhan modern.",
  ),
  Parfum(
    name: "Raenira",
    brand: "Saff & Co.",
    price: 320000,
    stock: 0,
    image: "assets/images/parfums/saffco_raenira.png",
    description: "Soft elegant scent, currently out of stock.",
  ),
];