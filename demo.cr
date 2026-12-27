# Command-line demo for ARA 5363 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5363"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5363.summary(lang)
puts Ara5363.privacy_note(lang)
puts
puts "== Ideas =="
Ara5363::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5363.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5363.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5363.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5363::Task.new("venue", true), Ara5363::Task.new("cake")]
guests = [Ara5363::Guest.new("Ana", 1, true), Ara5363::Guest.new("Bob", 1)]
moments = [Ara5363::Moment.new("19:00", "arrival"), Ara5363::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5363.tasks_done(tasks)}/#{tasks.size} (#{Ara5363.progress(Ara5363.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5363.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5363.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5363.budget_share(195.5, guests.size)}"
puts Ara5363.retrospective(moments, lang)
puts Ara5363.welcome("Allyson", lang)
