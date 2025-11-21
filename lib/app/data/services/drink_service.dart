import '../models/drink_model.dart';

class DrinkService {
  static List<DrinkModel> getAllDrinks() {
    return [
      // Coffee Category
      DrinkModel(
        id: '1',
        name: 'Caramel Macchiato',
        category: 'Coffee',
        image: 'assets/images/caramel_macchiato.jpg',
        rating: 4.8,
        calories: 250,
        carbs: 35,
        fat: 9,
        ingredients: [
          '2 shots espresso',
          '250ml steamed milk',
          '2 tbsp vanilla syrup',
          '2 tbsp caramel sauce',
          'Ice cubes'
        ],
        steps: [
          'Brew 2 shots of espresso',
          'Add vanilla syrup to glass',
          'Pour steamed milk',
          'Add espresso shots',
          'Drizzle caramel sauce on top'
        ],
        description: 'Kopi klasik dengan perpaduan manis karamel dan vanilla',
      ),
      DrinkModel(
        id: '2',
        name: 'Vietnamese Coffee',
        category: 'Coffee',
        image: 'assets/images/vietnamese_coffee.jpg',
        rating: 4.7,
        calories: 180,
        carbs: 28,
        fat: 5,
        ingredients: [
          '3 tbsp Vietnamese coffee grounds',
          '2 tbsp condensed milk',
          'Hot water',
          'Ice cubes'
        ],
        steps: [
          'Add condensed milk to glass',
          'Brew coffee using Vietnamese filter',
          'Let coffee drip into glass',
          'Stir well',
          'Add ice cubes'
        ],
        description: 'Kopi Vietnam yang kental dengan susu kental manis',
      ),
      DrinkModel(
        id: '3',
        name: 'Iced Americano',
        category: 'Coffee',
        image: 'assets/images/iced_americano.jpg',
        rating: 4.6,
        calories: 10,
        carbs: 2,
        fat: 0,
        ingredients: [
          '2 shots espresso',
          'Cold water',
          'Ice cubes'
        ],
        steps: [
          'Fill glass with ice cubes',
          'Brew 2 shots espresso',
          'Pour espresso over ice',
          'Add cold water',
          'Stir gently'
        ],
        description: 'Espresso dingin yang sederhana dan menyegarkan',
      ),
      
      // Smoothies Category
      DrinkModel(
        id: '4',
        name: 'Triple Berry Smoothie',
        category: 'Smoothies',
        image: 'assets/images/berry_smoothie.jpg',
        rating: 4.9,
        calories: 120,
        carbs: 32,
        fat: 3,
        ingredients: [
          '1.5 cups frozen triple berry mix',
          '1 medium frozen banana',
          '1/2 tablespoon chia seeds',
          '1/4 cup vanilla protein powder',
          '1.25 cups unsweetened almond milk'
        ],
        steps: [
          'Add all ingredients to blender',
          'Blend on high until smooth',
          'Add more milk if too thick',
          'Pour into glass',
          'Serve immediately'
        ],
        description: 'Smoothie berry segar penuh antioksidan',
      ),
      DrinkModel(
        id: '5',
        name: 'Mango Smoothie',
        category: 'Smoothies',
        image: 'assets/images/mango_smoothie.jpg',
        rating: 4.8,
        calories: 150,
        carbs: 38,
        fat: 2,
        ingredients: [
          '2 cups frozen mango chunks',
          '1 banana',
          '1 cup yogurt',
          '1/2 cup orange juice',
          '1 tbsp honey'
        ],
        steps: [
          'Combine all ingredients in blender',
          'Blend until creamy',
          'Taste and adjust sweetness',
          'Pour into glass',
          'Garnish with mango slice'
        ],
        description: 'Smoothie mangga tropical yang creamy',
      ),
      DrinkModel(
        id: '6',
        name: 'Green Detox Smoothie',
        category: 'Smoothies',
        image: 'assets/images/green_smoothie.jpg',
        rating: 4.5,
        calories: 95,
        carbs: 22,
        fat: 1,
        ingredients: [
          '2 cups spinach',
          '1 green apple',
          '1/2 cucumber',
          '1 banana',
          '1 cup coconut water',
          '1 tbsp lemon juice'
        ],
        steps: [
          'Wash all vegetables',
          'Add spinach and coconut water first',
          'Blend until smooth',
          'Add remaining ingredients',
          'Blend again until creamy'
        ],
        description: 'Smoothie hijau detox yang menyehatkan',
      ),
      
      // Milk Category
      DrinkModel(
        id: '7',
        name: 'Matcha Latte',
        category: 'Milk',
        image: 'assets/images/matcha_latte.jpg',
        rating: 4.7,
        calories: 140,
        carbs: 18,
        fat: 6,
        ingredients: [
          '2 tsp matcha powder',
          '300ml milk',
          '2 tbsp hot water',
          '1 tbsp honey',
          'Ice cubes'
        ],
        steps: [
          'Whisk matcha with hot water',
          'Heat milk until steaming',
          'Add honey to matcha',
          'Pour milk into matcha',
          'Stir well and add ice'
        ],
        description: 'Minuman matcha creamy dengan susu',
      ),
      DrinkModel(
        id: '8',
        name: 'Chocolate Milk',
        category: 'Milk',
        image: 'assets/images/chocolate_milk.jpg',
        rating: 4.9,
        calories: 200,
        carbs: 30,
        fat: 8,
        ingredients: [
          '300ml milk',
          '3 tbsp cocoa powder',
          '2 tbsp sugar',
          'Whipped cream',
          'Chocolate syrup'
        ],
        steps: [
          'Mix cocoa and sugar',
          'Add a little warm milk',
          'Stir until smooth',
          'Add remaining cold milk',
          'Top with whipped cream'
        ],
        description: 'Susu cokelat klasik yang creamy',
      ),
      DrinkModel(
        id: '9',
        name: 'Strawberry Milk',
        category: 'Milk',
        image: 'assets/images/strawberry_milk.jpg',
        rating: 4.8,
        calories: 160,
        carbs: 28,
        fat: 5,
        ingredients: [
          '1 cup fresh strawberries',
          '300ml milk',
          '2 tbsp condensed milk',
          'Ice cubes'
        ],
        steps: [
          'Blend strawberries with milk',
          'Add condensed milk',
          'Blend until smooth',
          'Strain if desired',
          'Serve over ice'
        ],
        description: 'Susu strawberry segar dan manis',
      ),
      
      // Tea Category
      DrinkModel(
        id: '10',
        name: 'Thai Tea',
        category: 'Tea',
        image: 'assets/images/thai_tea.jpg',
        rating: 4.9,
        calories: 180,
        carbs: 32,
        fat: 6,
        ingredients: [
          '4 tbsp Thai tea mix',
          '2 cups hot water',
          '3 tbsp condensed milk',
          '2 tbsp evaporated milk',
          'Ice cubes'
        ],
        steps: [
          'Steep tea in hot water for 5 minutes',
          'Strain tea leaves',
          'Let tea cool',
          'Fill glass with ice',
          'Pour tea and top with milk'
        ],
        description: 'Teh Thailand orange yang iconic',
      ),
      DrinkModel(
        id: '11',
        name: 'Lemon Tea',
        category: 'Tea',
        image: 'assets/images/lemon_tea.jpg',
        rating: 4.6,
        calories: 60,
        carbs: 15,
        fat: 0,
        ingredients: [
          '2 tea bags',
          '2 cups hot water',
          '1 lemon',
          '2 tbsp honey',
          'Ice cubes',
          'Mint leaves'
        ],
        steps: [
          'Steep tea for 3-4 minutes',
          'Remove tea bags',
          'Add lemon juice and honey',
          'Stir until dissolved',
          'Add ice and mint leaves'
        ],
        description: 'Teh lemon segar yang menyegarkan',
      ),
      DrinkModel(
        id: '12',
        name: 'Milk Tea',
        category: 'Tea',
        image: 'assets/images/milk_tea.jpg',
        rating: 4.8,
        calories: 170,
        carbs: 28,
        fat: 6,
        ingredients: [
          '2 black tea bags',
          '1 cup hot water',
          '1 cup milk',
          '2 tbsp sugar',
          'Boba pearls (optional)',
          'Ice cubes'
        ],
        steps: [
          'Steep tea in hot water',
          'Add sugar while hot',
          'Let cool to room temperature',
          'Cook boba if using',
          'Combine tea, milk, ice, and boba'
        ],
        description: 'Milk tea klasik dengan pilihan boba',
      ),
      
      // Non Coffee Category
      DrinkModel(
        id: '13',
        name: 'Fresh Orange Juice',
        category: 'Non Coffee',
        image: 'assets/images/orange_juice.jpg',
        rating: 4.7,
        calories: 110,
        carbs: 26,
        fat: 0,
        ingredients: [
          '4 fresh oranges',
          '1 tbsp honey (optional)',
          'Ice cubes'
        ],
        steps: [
          'Cut oranges in half',
          'Juice the oranges',
          'Strain if preferred',
          'Add honey if desired',
          'Serve over ice'
        ],
        description: 'Jus jeruk segar murni tanpa tambahan',
      ),
      DrinkModel(
        id: '14',
        name: 'Watermelon Juice',
        category: 'Non Coffee',
        image: 'assets/images/watermelon_juice.jpg',
        rating: 4.6,
        calories: 90,
        carbs: 23,
        fat: 0,
        ingredients: [
          '3 cups watermelon chunks',
          '1 tbsp lime juice',
          '1 tsp honey',
          'Mint leaves',
          'Ice cubes'
        ],
        steps: [
          'Remove watermelon seeds',
          'Blend watermelon until smooth',
          'Add lime juice and honey',
          'Strain through fine mesh',
          'Serve with mint and ice'
        ],
        description: 'Jus semangka segar untuk hari panas',
      ),
      DrinkModel(
        id: '15',
        name: 'Cucumber Lime',
        category: 'Non Coffee',
        image: 'assets/images/cucumber_lemonade.jpg',
        rating: 4.5,
        calories: 50,
        carbs: 13,
        fat: 0,
        ingredients: [
          '1 cucumber',
          '3 lemons',
          '3 tbsp sugar',
          '4 cups water',
          'Ice cubes',
          'Mint leaves'
        ],
        steps: [
          'Blend cucumber with water',
          'Strain cucumber juice',
          'Add lemon juice and sugar',
          'Stir until sugar dissolves',
          'Serve with ice and mint'
        ],
        description: 'Lemonade dengan sensasi segar mentimun',
      ),
    ];
  }

  static List<String> getCategories() {
    return [
      'Rekomendasi',
      'Coffee',
      'Smoothies',
      'Milk',
      'Tea',
      'Non Coffee',
    ];
  }
}