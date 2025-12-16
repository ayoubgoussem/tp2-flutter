# tp2-flutter

TP2 Flutter - Gestion d'État et Intégration d'API

## 📋 Description du Projet

Ce projet Flutter implémente deux exercices pratiques sur la gestion d'état et l'intégration d'API :

- **Exercice 1** : Application Quiz avec deux approches de gestion d'état (Provider et BLoC)
- **Exercice 2** : Application Météo avec intégration de l'API OpenWeatherMap

## 📝 Exercice 1 : Application Quiz

### Objectif
Créer une application de quiz sur les fruits et légumes avec **deux implémentations différentes** de gestion d'état pour comprendre leurs différences et cas d'usage.

### Questions du Quiz
Le quiz contient 5 questions sur la catégorisation des fruits et légumes :
1. L'avocat est un fruit
2. La rhubarbe est un légume
3. La banane est une baie
4. Le poivron est un fruit
5. L'aubergine est un légume

### 🔄 Implémentation 1 : Provider Pattern

**Fichiers clés** :
- `lib/data/providers/quiz_provider.dart` - Classe qui gère l'état
- `lib/data/models/quiz_model.dart` - Modèle de données des questions
- `lib/presentation/screens/quiz_provider_screen.dart` - Interface utilisateur

**Principe de fonctionnement** :
1. La classe `QuizProvider` étend `ChangeNotifier`
2. Lorsque l'état change (réponse à une question), on appelle `notifyListeners()`
3. L'UI écoute ces changements avec `ChangeNotifierProvider` et `Consumer<QuizProvider>`
4. L'UI se met à jour automatiquement

### 🏛️ Implémentation 2 : BLoC Pattern

**Fichiers clés** :
- `lib/business_logic/events/quiz_event.dart` - Définition des événements
- `lib/business_logic/blocs/quiz_state.dart` - Définition des états
- `lib/business_logic/blocs/quiz_bloc.dart` - Logique de traitement
- `lib/presentation/screens/quiz_bloc_screen.dart` - Interface utilisateur

**Principe de fonctionnement** :
1. L'UI envoie des **Events** (ex: `AnswerQuestion`, `RestartQuiz`)
2. Le **BLoC** traite l'événement dans sa logique métier
3. Le **BLoC** émet un nouveau **State** (ex: `QuizInProgress`, `QuizCompleted`)
4. L'UI écoute les changements de **State** avec `BlocBuilder` et se reconstruit

## 🌤️ Exercice 2 : Application Météo

### Objectif
Créer une application météo qui interroge l'API OpenWeatherMap pour afficher les conditions météorologiques actuelles et les prévisions.

### Fonctionnalités

1. **Recherche de ville**
   - Barre de recherche avec autocomplétion
   - Suggestions de villes en temps réel via l'API Geocoding
   - Gestion des erreurs (ville introuvable)

2. **Affichage de la météo actuelle**
   - Température actuelle
   - Humidité
   - Précipitation
   - Vitesse du vent
   - Pression atmosphérique
   - Description météo
   - Icône météo correspondante

3. **Prévisions météorologiques**
   - Prévisions sur 4 jours
   - Températures min/max
   - Icônes météo
   - Interface en cartes

4. **Interface utilisateur**
   - Design moderne avec Material Design 3
   - Animations d'apparition (FadeIn)
   - Icônes FontAwesome pour la météo
   - Interface responsive

### Architecture de l'exercice météo

**Fichiers clés** :
- `lib/data/repositories/weather_repository.dart` - Appels API
- `lib/data/models/weather_model.dart` - Modèle de données météo
- `lib/data/models/geocoding_model.dart` - Modèle de géolocalisation
- `lib/data/providers/weather_provider.dart` - Gestion d'état (Provider)
- `lib/presentation/screens/weather_screen.dart` - Interface utilisateur
- `lib/presentation/widgets/` - Widgets de cartes météo

**Pattern utilisé** : Provider (pour la cohérence avec l'exercice 1)


## 📚 Ressources Flutter

Pour approfondir vos connaissances en Flutter :

- [Documentation officielle Flutter](https://docs.flutter.dev/)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Provider Package](https://pub.dev/packages/provider)
- [BLoC Package](https://pub.dev/packages/flutter_bloc)
- [OpenWeatherMap API Documentation](https://openweathermap.org/api)

---