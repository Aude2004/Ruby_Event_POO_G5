# lignes très pratiques qui appellent les gems du Gemfile. On verra plus tard comment s'en servir ;) - ça évite juste les "require" partout
require 'bundler'
Bundler.require

# lignes qui appellent les fichiers lib/user.rb et lib/event.rb
# comme ça, tu peux faire User.new dans ce fichier d'application. Top.
require_relative 'lib/user'
require_relative 'lib/event'


# Maintenant c'est open bar pour tester ton application. Tous les fichiers importants sont chargés
# Tu peux faire User.new, Event.new, binding.pry, User.all, etc.


# Création d'utilisateurs
user1 = User.new("julie@email.com", 25)
user2 = User.new("jean@email.com", 30)

# Création d'un événement
event = Event.new(
  "2026-03-10 14:00",
  30,
  "Réunion projet",
  [user1.email, user2.email]
)

# Affichage de l'événement
event.to_s

# Tester des méthodes
puts "Date de fin : #{event.end_date}"
puts "Événement passé ? #{event.is_past?}"
puts "Événement bientôt ? #{event.is_soon?}"


event = Event.new("2019-01-13 09:00", 10, "standup quotidien", ["truc@machin.com", "bidule@chose.fr"])

puts "Titre : #{event.title}"
puts "Début : #{event.start_date}"
puts "Durée : #{event.duration} minutes"
puts "Invités : #{event.attendees.join(", ")}"

event.attendees << "nouvel@invité.com"
puts "Invités mis à jour : #{event.attendees.join(", ")}"