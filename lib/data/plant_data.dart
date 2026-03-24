
import '../models/plant.dart';

class PlantData {
  static List<Plant> getPlants() {
    return [

      // ──────────────────────────────────────────
      // 1. BAOBAB
      // ──────────────────────────────────────────
      const Plant(
        id: 1,
        name: 'Baobab',
        latinName: 'Adansonia digitata',
        mooreeName: 'Tuega',
        emoji: '🌳',
        category: 'Arbre sacré',
        colorHex: '#FFF3E0',
        description:
        'Appelé « Tuega » en mooré, le Baobab est l\'arbre-pharmacien '
            'du Burkina Faso. Vénéré depuis des millénaires, chaque partie '
            '— feuilles, fruits, écorce, racines — possède des vertus '
            'médicinales reconnues par les tradipraticiens burkinabè.',
        tags: ['Anti-asthme', 'Fièvre', 'Cicatrisant', 'Nutritif'],
        vertus: [
          Vertu(
            icon: '🫁',
            title: 'Anti-asthme',
            description:
            'La poudre de fruit (pain de singe) soulage la crise d\'asthme : '
                'une demi cuillère à café à avaler avec de l\'eau au début de la crise.',
          ),
          Vertu(
            icon: '🌡️',
            title: 'Fièvre & Paludisme',
            description:
            'Décoction d\'écorce : boire un demi-verre matin, midi et soir '
                'pendant 3 jours pour faire baisser la fièvre.',
          ),
          Vertu(
            icon: '💪',
            title: 'Super-aliment nutritif',
            description:
            'Le fruit est riche en vitamine C, calcium et antioxydants. '
                'Consommé par les enfants pour lutter contre la malnutrition.',
          ),
          Vertu(
            icon: '🩹',
            title: 'Cicatrisant & Anti-brûlures',
            description:
            'Écorce cuite dans le beurre de karité : badigeonner les brûlures '
                'matin et soir pendant 5 à 6 jours.',
          ),
        ],
        usageText:
        'Fruit : poudre (pain de singe) à sucer ou diluer dans l\'eau. '
            'Écorce : décoction 20 min dans 1 litre d\'eau, boire ½ verre 3×/jour. '
            'Feuilles : infusion dans eau bouillante, boire matin et soir.',
        warning:
        'Respecter les doses indiquées. En cas de traitement médical '
            'en cours, consulter un professionnel de santé avant usage.',
      ),

      // ──────────────────────────────────────────
      // 2. MORINGA
      // ──────────────────────────────────────────
      const Plant(
        id: 2,
        name: 'Moringa',
        latinName: 'Moringa oleifera',
        mooreeName: 'Arzan-tiiga',
        emoji: '🌿',
        category: 'Arbre miracle',
        colorHex: '#E8F5E9',
        description:
        'Surnommé « Arzan-tiiga » (arbre de la richesse) en mooré, '
            'le Moringa est appelé l\'arbre aux 300 bienfaits. Particulièrement '
            'utilisé contre la malnutrition infantile et le diabète au Burkina Faso.',
        tags: ['Malnutrition', 'Diabète', 'Paludisme', 'Lactation'],
        vertus: [
          Vertu(
            icon: '👶',
            title: 'Anti-malnutrition',
            description:
            'Les feuilles en poudre ajoutées à la bouillie des enfants '
                'corrigent les carences et stimulent la croissance.',
          ),
          Vertu(
            icon: '🩸',
            title: 'Régule le diabète',
            description:
            'Feuilles macérées dans l\'eau froide une nuit : boire ½ verre '
                'matin et midi pour réguler la glycémie.',
          ),
          Vertu(
            icon: '🤱',
            title: 'Stimule la lactation',
            description:
            'Ajouté à la bouillie des femmes allaitantes, il augmente '
                'la production de lait maternel.',
          ),
          Vertu(
            icon: '🦠',
            title: 'Anti-paludéen',
            description:
            'Propriétés antiparasitaires reconnues, utilisé en décoction '
                'pour combattre le paludisme.',
          ),
        ],
        usageText:
        'Feuilles fraîches : macération dans 1 calebasse d\'eau froide '
            'une nuit, filtrer, boire ½ verre matin et midi. '
            'Poudre de feuilles séchées : 1 à 2 c. à soupe dans la bouillie quotidienne.',
        warning:
        'La racine contient des alcaloïdes — ne pas consommer en grande quantité. '
            'Éviter pendant la grossesse sans avis médical.',
      ),

      // ──────────────────────────────────────────
      // 3. KARITÉ
      // ──────────────────────────────────────────
      const Plant(
        id: 3,
        name: 'Karité',
        latinName: 'Vitellaria paradoxa',
        mooreeName: 'Taanga',
        emoji: '🌰',
        category: 'Arbre des femmes',
        colorHex: '#FDF3E0',
        description:
        'Le Karité, « Taanga » en mooré, est l\'arbre sacré des femmes '
            'du Burkina Faso. Son beurre extrait des noix est utilisé depuis '
            'des siècles aussi bien comme aliment que comme médicament traditionnel.',
        tags: ['Peau', 'Cicatrisant', 'Anti-douleur', 'Soin bébé'],
        vertus: [
          Vertu(
            icon: '💆',
            title: 'Soin de la peau',
            description:
            'Le beurre brut hydrate intensément la peau sèche, '
                'traite les gerçures et l\'eczéma.',
          ),
          Vertu(
            icon: '🩹',
            title: 'Cicatrisant puissant',
            description:
            'Mélangé à des écorces médicinales et chauffé, il accélère '
                'la guérison des plaies et des brûlures.',
          ),
          Vertu(
            icon: '🦴',
            title: 'Anti-douleur musculaire',
            description:
            'Frictionner la région douloureuse avec le beurre chaud '
                'matin et soir soulage rhumatismes et douleurs articulaires.',
          ),
          Vertu(
            icon: '👶',
            title: 'Soin bébé',
            description:
            'Utilisé pour masser les nourrissons, assouplir leur peau '
                'et traiter l\'irritation du siège.',
          ),
        ],
        usageText:
        'Application directe du beurre brut sur peau sèche ou blessures 2×/jour. '
            'Chauffer légèrement le beurre avec des écorces médicinales '
            'pour usage sur brûlures.',
        warning:
        'Utiliser du beurre de karité pur non raffiné. '
            'Tester sur petite zone en cas d\'allergie connue.',
      ),

      // ──────────────────────────────────────────
      // 4. NEEM
      // ──────────────────────────────────────────
      const Plant(
        id: 4,
        name: 'Neem',
        latinName: 'Azadirachta indica',
        mooreeName: 'Kinkiriga',
        emoji: '🍃',
        category: 'Anti-paludéen',
        colorHex: '#E8F5E9',
        description:
        'Le Neem, « Kinkiriga » en mooré, est l\'un des remèdes '
            'anti-paludéens les plus utilisés au Burkina Faso. Planté dans '
            'tout le pays, il est intégré dans la pharmacopée burkinabè '
            'pour ses vertus thérapeutiques multiples.',
        tags: ['Paludisme', 'Fièvre', 'Antibactérien', 'Hygiène'],
        vertus: [
          Vertu(
            icon: '🦟',
            title: 'Anti-paludéen',
            description:
            'Décoction de feuilles : boire un demi-verre 3×/jour '
                'pendant 4 jours pour combattre les accès palustres.',
          ),
          Vertu(
            icon: '🌡️',
            title: 'Fébrifuge puissant',
            description:
            'Fait baisser rapidement la fièvre. Utiliser aussi en bain '
                'de vapeur : respirer la vapeur des feuilles bouillies.',
          ),
          Vertu(
            icon: '🦠',
            title: 'Antibactérien & Antifongique',
            description:
            'Les feuilles appliquées sur les plaies préviennent les infections. '
                'Efficace contre teigne et gale.',
          ),
          Vertu(
            icon: '🦷',
            title: 'Hygiène bucco-dentaire',
            description:
            'Les tiges de neem servent de brosse à dents traditionnelle, '
                'blanchissent les dents et assainissent la bouche.',
          ),
        ],
        usageText:
        'Décoction : 10 feuilles dans 1 litre d\'eau bouillante, infuser 20 min, '
            'boire ½ verre 3×/jour. Bain de vapeur : faire bouillir une poignée '
            'de feuilles, se couvrir la tête et respirer 10 minutes.',
        warning:
        'Ne pas utiliser sur une longue durée sans avis médical. '
            'Déconseillé aux femmes enceintes et aux jeunes enfants en usage interne.',
      ),

      // ──────────────────────────────────────────
      // 5. GUIERA
      // ──────────────────────────────────────────
      const Plant(
        id: 5,
        name: 'Guiera',
        latinName: 'Guiera senegalensis',
        mooreeName: 'Geloki',
        emoji: '🌾',
        category: 'Plante des Peuls',
        colorHex: '#F5F0E0',
        description:
        'Le Guiera senegalensis, « Geloki » en peul, est selon la légende '
            'la plante aînée de toutes les autres. Très utilisé par les Peuls '
            'du Burkina Faso, il est réputé pour ses vertus antitussives '
            'exceptionnelles.',
        tags: ['Toux', 'Bronchite', 'Fièvre', 'Digestif'],
        vertus: [
          Vertu(
            icon: '🫁',
            title: 'Antitussif remarquable',
            description:
            'Les épis floraux en décoction ou inhalation soulagent la toux '
                'persistante, la bronchite et les infections respiratoires.',
          ),
          Vertu(
            icon: '🌡️',
            title: 'Contre la fièvre',
            description:
            'Décoction des feuilles : boire ½ verre matin et soir '
                'pour réduire la fièvre liée au paludisme.',
          ),
          Vertu(
            icon: '🤧',
            title: 'Décongestionnant',
            description:
            'Inhalation de vapeur des feuilles bouillies : décongestionne '
                'les voies respiratoires en 10 minutes.',
          ),
          Vertu(
            icon: '🍵',
            title: 'Digestif',
            description:
            'Tisane de feuilles : soulage les maux de ventre, diarrhées '
                'légères et troubles digestifs.',
          ),
        ],
        usageText:
        'Inhalation : faire bouillir une dizaine d\'épis floraux dans 2 litres '
            'd\'eau, se couvrir la tête et respirer 10 min. '
            'Décoction buvable : 20 feuilles bouillies 15 min dans 2 litres '
            'd\'eau, boire en 2 jours.',
        warning:
        'Les dosages précis sont gardés par les tradipraticiens. '
            'Demander conseil à un guérisseur traditionnel de confiance. '
            'Éviter chez les femmes enceintes.',
      ),

      // ──────────────────────────────────────────
      // 6. TAMARINIER
      // ──────────────────────────────────────────
      const Plant(
        id: 6,
        name: 'Tamarinier',
        latinName: 'Tamarindus indica',
        mooreeName: 'Puga',
        emoji: '🫘',
        category: 'Arbre fruitier',
        colorHex: '#FCE4EC',
        description:
        'Le Tamarinier, « Puga » en mooré, est un arbre aux multiples '
            'usages alimentaires et médicinaux au Burkina Faso. Sa pulpe acidulée '
            'est intégrée dans la bouillie des enfants pour stimuler l\'appétit '
            'et corriger les carences nutritionnelles.',
        tags: ['Diarrhée', 'Appétit', 'Fièvre', 'Peau'],
        vertus: [
          Vertu(
            icon: '🍽️',
            title: 'Stimule l\'appétit',
            description:
            'La pulpe du fruit ajoutée à la bouillie des enfants '
                'stimule l\'appétit et améliore la nutrition.',
          ),
          Vertu(
            icon: '🤒',
            title: 'Anti-diarrhéique',
            description:
            'Décoction de pulpe de fruit : efficace contre diarrhées, '
                'dysenteries et troubles intestinaux.',
          ),
          Vertu(
            icon: '🌡️',
            title: 'Fébrifuge',
            description:
            'Infusion d\'écorces de tamarinier : fait baisser la fièvre '
                'et soulage les états grippaux.',
          ),
          Vertu(
            icon: '🧴',
            title: 'Soins de la peau',
            description:
            'La pulpe appliquée sur la peau soulage les irritations, '
                'éruptions cutanées et démangeaisons.',
          ),
        ],
        usageText:
        'Boisson fraîche : dissoudre la pulpe du fruit dans l\'eau froide, '
            'filtrer et boire. Décoction médicinale : écorces bouillies 10 min '
            'dans 1 litre d\'eau, boire ½ verre 3×/jour.',
        warning:
        'Consommation excessive peut avoir un effet laxatif. '
            'Ne pas confondre la pulpe comestible avec d\'autres parties de l\'arbre.',
      ),
    ];
  }
}