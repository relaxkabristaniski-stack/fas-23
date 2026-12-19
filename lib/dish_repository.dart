import 'dish.dart';

abstract class DishRepository {
  List<Dish> getDishes();
}

class StaticDishRepository implements DishRepository {
  final List<Dish> _dishes = const [
    Dish(id: 1, name: 'Пицца', price: 450,
        image: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500'),
    Dish(id: 2, name: 'Бургер', price: 380,
        image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500'),
    Dish(id: 3, name: 'Суши', price: 520,
        image: 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=500'),
    Dish(id: 4, name: 'Паста', price: 410,
        image: 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=500'),
    Dish(id: 5, name: 'Салат', price: 350,
        image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500'),
    Dish(id: 6, name: 'Шашлык', price: 600,
        image: 'https://images.unsplash.com/photo-1544025162-d76694265947?w=500'),
    Dish(id: 7, name: 'Плов', price: 300,
        image: 'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=500'),
    Dish(id: 8, name: 'Рамен', price: 480,
        image: 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=500'),
    Dish(id: 9, name: 'Тако', price: 320,
        image: 'https://images.unsplash.com/photo-1551503188-5f7e9b5f9c9f?w=500'),
    Dish(id: 10, name: 'Стейк', price: 850,
        image: 'https://images.unsplash.com/photo-1600891964599-f61ba0e24092?w=500'),
    Dish(id: 11, name: 'Блины', price: 220,
        image: 'https://images.unsplash.com/photo-1528207776546-365bb710ee93?w=500'),
    Dish(id: 12, name: 'Омлет', price: 180,
        image: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=500'),
    Dish(id: 13, name: 'Суп', price: 260,
        image: 'https://images.unsplash.com/photo-1547592180-85f173990554?w=500'),
    Dish(id: 14, name: 'Овощной салат', price: 240,
        image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500'),
    Dish(id: 15, name: 'Картофель фри', price: 160,
        image: 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=500'),
    Dish(id: 16, name: 'Хот-дог', price: 210,
        image: 'https://images.unsplash.com/photo-1612392062798-2dbaa8f8f6e4?w=500'),
    Dish(id: 17, name: 'Панкейки', price: 290,
        image: 'https://images.unsplash.com/photo-1528207776546-365bb710ee93?w=500'),
    Dish(id: 18, name: 'Торт', price: 270,
        image: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=500'),
    Dish(id: 19, name: 'Мороженое', price: 150,
        image: 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=500'),
    Dish(id: 20, name: 'Круассан', price: 190,
        image: 'https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=500'),
  ];

  @override
  List<Dish> getDishes() => List.unmodifiable(_dishes);
}