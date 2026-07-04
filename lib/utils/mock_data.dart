import '../models/dish.dart';

final List<Dish> mockDishes = [
  Dish(
    name: 'Burger',
    description: 'Grilled patty with cheese, lettuce, and house sauce',
    price: '₹120',
    isVeg: false,
  ),
  Dish(
    name: 'Veg Rice',
    description: 'Steamed rice with mixed vegetables and light spices',
    price: '₹100',
    isVeg: true,
  ),
  Dish(
    name: 'Chicken Biryani',
    description: 'Slow-cooked basmati rice layered with spiced chicken',
    price: '₹250',
    isVeg: false,
  ),
];