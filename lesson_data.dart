class LearningItem {
  final String english;
  final String arabic;
  final String emoji;
  final String? soundHint;
  const LearningItem(this.english, this.arabic, this.emoji, {this.soundHint});
}

const alphabetItems = <LearningItem>[
  LearningItem('Apple', 'تفاحة', '🍎'), LearningItem('Ball', 'كرة', '⚽'),
  LearningItem('Cat', 'قطة', '🐱'), LearningItem('Dog', 'كلب', '🐶'),
  LearningItem('Elephant', 'فيل', '🐘'), LearningItem('Fish', 'سمكة', '🐠'),
  LearningItem('Giraffe', 'زرافة', '🦒'), LearningItem('House', 'منزل', '🏠'),
  LearningItem('Ice cream', 'مثلجات', '🍦'), LearningItem('Juice', 'عصير', '🧃'),
  LearningItem('Kite', 'طائرة ورقية', '🪁'), LearningItem('Lion', 'أسد', '🦁'),
  LearningItem('Moon', 'قمر', '🌙'), LearningItem('Nest', 'عش', '🪺'),
  LearningItem('Orange', 'برتقال', '🍊'), LearningItem('Pencil', 'قلم رصاص', '✏️'),
  LearningItem('Queen', 'ملكة', '👑'), LearningItem('Rabbit', 'أرنب', '🐰'),
  LearningItem('Sun', 'شمس', '☀️'), LearningItem('Tiger', 'نمر', '🐯'),
  LearningItem('Umbrella', 'مظلة', '☂️'), LearningItem('Van', 'شاحنة صغيرة', '🚐'),
  LearningItem('Whale', 'حوت', '🐳'), LearningItem('Xylophone', 'آلة إكسيليفون', '🎼'),
  LearningItem('Yo-yo', 'يويو', '🪀'), LearningItem('Zebra', 'حمار وحشي', '🦓'),
];

const animalItems = <LearningItem>[
  LearningItem('Lion', 'أسد', '🦁'), LearningItem('Elephant', 'فيل', '🐘'),
  LearningItem('Giraffe', 'زرافة', '🦒'), LearningItem('Monkey', 'قرد', '🐒'),
  LearningItem('Rabbit', 'أرنب', '🐰'), LearningItem('Cat', 'قطة', '🐱'),
  LearningItem('Dog', 'كلب', '🐶'), LearningItem('Horse', 'حصان', '🐴'),
  LearningItem('Cow', 'بقرة', '🐮'), LearningItem('Dolphin', 'دولفين', '🐬'),
  LearningItem('Fox', 'ثعلب', '🦊'), LearningItem('Bear', 'دب', '🐻'),
];

const vehicleItems = <LearningItem>[
  LearningItem('Car', 'سيارة', '🚗'), LearningItem('Bus', 'حافلة', '🚌'),
  LearningItem('Ambulance', 'سيارة إسعاف', '🚑'),
  LearningItem('Police car', 'سيارة شرطة', '🚓'),
  LearningItem('Fire truck', 'سيارة إطفاء', '🚒'),
  LearningItem('Airplane', 'طائرة', '✈️'), LearningItem('Helicopter', 'مروحية', '🚁'),
  LearningItem('Train', 'قطار', '🚆'), LearningItem('Ship', 'سفينة', '🚢'),
  LearningItem('Bicycle', 'دراجة', '🚲'), LearningItem('Tractor', 'جرار', '🚜'),
  LearningItem('Motorcycle', 'دراجة نارية', '🏍️'),
];

const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'.split('');
