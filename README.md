# 📅 Calendrier POO — Ruby

Une application Ruby orientée objet pour gérer des événements et des utilisateurs, construite comme introduction à la **Programmation Orientée Objet (POO)**.

---

## 📁 Structure du projet

```
mon_projet/
├── lib/
│   ├── event.rb       # Classe Event
│   └── user.rb        # Classe User
├── app.rb             # Point d'entrée de l'application
├── Gemfile            # Dépendances
├── Gemfile.lock
└── .env               # Variables d'environnement (non versionné)
```

---

## ⚙️ Installation

### 1. Cloner le dépôt

```bash
git clone https://github.com/<votre-utilisateur>/calendrier_poo.git
cd calendrier_poo
```

### 2. Installer les dépendances

```bash
bundle install
```

---

## 🧩 Les classes

### 👤 Classe `User` — `lib/user.rb`

Représente un utilisateur de l'application.

**Attributs :**

| Attribut | Type | Description |
|----------|------|-------------|
| `@email` | String | Adresse e-mail de l'utilisateur |
| `@age` | Integer | Âge de l'utilisateur |

**Créer un utilisateur :**

```ruby
julie = User.new("julie@email.com", 32)
puts julie.email  # => "julie@email.com"
puts julie.age    # => 32
```

**Méthodes disponibles :**

```ruby
# Récupérer tous les utilisateurs créés
User.all
# => [#<User @email="julie@email.com">, ...]

# Trouver un utilisateur par e-mail
User.find_by_email("julie@email.com")
# => #<User @email="julie@email.com", @age=32>
```

---

### 📆 Classe `Event` — `lib/event.rb`

Représente un événement du calendrier.

**Attributs :**

| Attribut | Type | Description |
|----------|------|-------------|
| `@start_date` | Time | Date et heure de début |
| `@duration` | Integer | Durée en minutes |
| `@title` | String | Titre de l'événement |
| `@attendees` | Array | Liste des e-mails des participants |

> ⚠️ La `start_date` est automatiquement convertie en objet `Time` lors de la création, même si vous passez un string.

**Créer un événement :**

```ruby
event = Event.new("2026-03-10 14:00", 30, "Réunion projet", ["julie@email.com", "jean@email.com"])
```

**Méthodes disponibles :**

```ruby
# Décaler l'événement de 24h
event.postpone_24h

# Obtenir la date de fin (start_date + durée)
event.end_date
# => 2026-03-10 14:30:00

# Savoir si l'événement est passé
event.is_past?   # => true / false

# Savoir si l'événement est dans le futur
event.is_future? # => true / false

# Savoir si l'événement commence dans moins de 30 minutes
event.is_soon?   # => true / false

# Afficher l'événement de façon lisible
event.to_s
# Titre : Réunion projet
# Date de début : 2026-03-10 14:00:00
# Durée : 30 minutes
# Invités : julie@email.com, jean@email.com
```

---

## 🚀 Utilisation — `app.rb`

Le fichier `app.rb` est le point d'entrée. Il charge les deux classes et vous permet de tester l'application :

```ruby
require 'bundler'
Bundler.require
require_relative 'lib/user'
require_relative 'lib/event'

# Créer des utilisateurs
user1 = User.new("julie@email.com", 25)
user2 = User.new("jean@email.com", 30)

# Créer un événement avec ces utilisateurs
event = Event.new("2026-03-10 14:00", 30, "Réunion projet", [user1.email, user2.email])

# Afficher l'événement
event.to_s

# Tester les méthodes
puts event.end_date
puts event.is_past?
puts event.is_soon?

# Ajouter un participant après création
event.attendees << "nouvel@invite.com"
```

Exécuter l'application :

```bash
ruby app.rb
```

---

## 🧪 Exemples de résultats

```
Titre : Réunion projet
Date de début : 2026-03-10 14:00:00 +0100
Durée : 30 minutes
Invités : julie@email.com, jean@email.com

Date de fin : 2026-03-10 14:30:00 +0100
Événement passé ? false
Événement bientôt ? false
```

---

## 💡 Concepts POO illustrés

| Concept | Où |
|--------|-----|
| `attr_accessor` | Lecture et modification des attributs |
| Variables d'instance `@` | Données propres à chaque objet |
| Variables de classe `@@` | Liste partagée de tous les utilisateurs (`@@users`) |
| Méthodes d'instance | `postpone_24h`, `is_past?`, `to_s`… |
| Méthodes de classe | `User.all`, `User.find_by_email` |

---

