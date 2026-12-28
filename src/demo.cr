# Command-line demo for ARA 5764 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5764"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5764.summary(lang)
puts Ara5764.privacy_note(lang)
puts
puts "== Ideas =="
Ara5764::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5764.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5764.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5764.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5764::Task.new("venue", true), Ara5764::Task.new("cake")]
guests = [Ara5764::Guest.new("Ana", 1, true), Ara5764::Guest.new("Bob", 1)]
moments = [Ara5764::Moment.new("19:00", "arrival"), Ara5764::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5764.tasks_done(tasks)}/#{tasks.size} (#{Ara5764.progress(Ara5764.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5764.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5764.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5764.budget_share(195.5, guests.size)}"
puts Ara5764.retrospective(moments, lang)
puts Ara5764.welcome("Allyson", lang)
