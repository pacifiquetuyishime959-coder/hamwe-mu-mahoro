class HamweActivity {
  final String id;
  final String titleFr;
  final String titleRn;
  final String category;
  final String location;
  final String date;
  final String organizer;
  int participants;
  bool joined;

  HamweActivity({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.category,
    required this.location,
    required this.date,
    required this.organizer,
    required this.participants,
    this.joined = false,
  });
}

class HamweDialogueTopic {
  final String id;
  final String titleFr;
  final String titleRn;
  final List<String> questionsFr;
  final List<String> questionsRn;

  const HamweDialogueTopic({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.questionsFr,
    required this.questionsRn,
  });
}

class HamwePeaceLesson {
  final String id;
  final String icon;
  final String titleFr;
  final String titleRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const HamwePeaceLesson({
    required this.id,
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

final List<HamweActivity> initialHamweActivities = [
  HamweActivity(
    id: 'A1',
    titleFr: 'Nettoyons ensemble notre quartier',
    titleRn: 'Tugire isuku muri karitiye yacu hamwe',
    category: 'Environnement',
    location: 'Mugere',
    date: '20 janv.',
    organizer: 'Association communautaire partenaire',
    participants: 18,
  ),
  HamweActivity(
    id: 'A2',
    titleFr: 'Journée de solidarité et collecte scolaire',
    titleRn: 'Umusi w’ugufashanya n’ibikoresho vy’ishure',
    category: 'Solidarité',
    location: 'Kanyosha',
    date: '25 janv.',
    organizer: 'Collectif des jeunes bénévoles',
    participants: 24,
  ),
  HamweActivity(
    id: 'A3',
    titleFr: 'Plantation d’arbres communautaire',
    titleRn: 'Gutera ibiti hamwe',
    category: 'Environnement',
    location: 'Kinindo',
    date: '02 fév.',
    organizer: 'Initiative verte pour tous',
    participants: 15,
  ),
  HamweActivity(
    id: 'A4',
    titleFr: 'Atelier de dialogue et écoute active',
    titleRn: 'Inama y’ikiyago no kwumvirizanya',
    category: 'Dialogue',
    location: 'Ngagara',
    date: '08 fév.',
    organizer: 'Facilitateurs communautaires',
    participants: 12,
  ),
];

const List<HamweDialogueTopic> hamweDialogueTopics = [
  HamweDialogueTopic(
    id: 'D1',
    titleFr: 'Comment mieux travailler ensemble dans notre quartier ?',
    titleRn: 'Twokorera hamwe neza gute muri karitiye yacu ?',
    questionsFr: [
      'Quels obstacles empêchent les habitants de collaborer ?',
      'Comment pouvons-nous mieux nous connaître au quotidien ?',
      'Quelles activités concrètes pouvons-nous réaliser ensemble ?',
    ],
    questionsRn: [
      'Ni izihe ntambamyi zibuza abanyagihugu gukorera hamwe ?',
      'Twomenyana neza gute mu buzima bwa misi yose ?',
      'Ni ibihe bikorwa twokorera hamwe ?',
    ],
  ),
  HamweDialogueTopic(
    id: 'D2',
    titleFr: 'Lutter contre les préjugés et les incompréhensions',
    titleRn: 'Kurwanya urwanko no kutumvikana',
    questionsFr: [
      'Pourquoi ne faut-il pas généraliser le comportement d’une seule personne ?',
      'Comment réagir calmement face à un malentendu ?',
      'Quand demander l’aide d’un facilitateur formé ?',
    ],
    questionsRn: [
      'Kubera iki tudakwiye guharura ikosa ry’umuntu umwe ku bandi bose ?',
      'Twoyifata gute neza mu gihe habaye kutumvikana ?',
      'Ni ryari dukwiye gusaba imfashanyo y’umuhuza ?',
    ],
  ),
];

const List<HamwePeaceLesson> hamwePeaceLessons = [
  HamwePeaceLesson(
    id: 'L1',
    icon: '🤝',
    titleFr: 'Respecter la diversité des convictions',
    titleRn: 'Kwubahana mu vyo twemera',
    pointsFr: [
      'Chaque habitant a droit au respect et à la participation communautaire.',
      'Les croyances différentes n’empêchent pas de construire des projets communs.',
      'Privilégier la coopération autour des besoins partagés du quartier.',
    ],
    pointsRn: [
      'Umuntu wese afise uburenganzira bwo kwubahwa no kwitabira ibikorwa.',
      'Ukutemera kumwe ntibibuza gukorera hamwe imishinga y’iterambere.',
      'Shirira imbere ugufashanya ku bikenewe muri karitiye.',
    ],
  ),
  HamwePeaceLesson(
    id: 'L2',
    icon: '🕊️',
    titleFr: 'Gérer les incompréhensions pacifiquement',
    titleRn: 'Gutorera inyishu kutumvikana mu mahoro',
    pointsFr: [
      'Écouter sans interrompre et chercher à comprendre avant de juger.',
      'Éviter les insultes et les généralisations sur une communauté.',
      'Demander l’appui d’un facilitateur communautaire si la situation devient difficile.',
    ],
    pointsRn: [
      'Umviriza utaciramwo kandi urondere gutahura imbere yo gucira urubanza.',
      'Irinde ibitutsi no guharura ikosa ry’umuntu ku murwi wose.',
      'Saba imfashanyo y’umuhuza mu gihe ibintu birushanye.',
    ],
  ),
  HamwePeaceLesson(
    id: 'L3',
    icon: '🛡️',
    titleFr: 'Prévenir les discriminations',
    titleRn: 'Gukingira ivangura',
    pointsFr: [
      'Toutes les activités communautaires doivent rester ouvertes à tous.',
      'Ne jamais exclure quelqu’un en raison de sa confession religieuse.',
      'Signaler de façon confidentielle tout comportement discriminatoire.',
    ],
    pointsRn: [
      'Ibikorwa vyose vy’abanyagihugu bitegerezwa kuguma vyuguruwe kuri bose.',
      'Ntukirukane umuntu kubera idini ryiwe.',
      'Menyesha mu ibanga ikintu cose c’ivangura.',
    ],
  ),
];
