# Command-line demo for ARA 5476 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5476"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5476.summary(lang)
puts Ara5476.privacy_note(lang)
puts
puts "== Ideas =="
Ara5476::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5476.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5476.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5476.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5476::Task.new("venue", true), Ara5476::Task.new("cake")]
guests = [Ara5476::Guest.new("Ana", 1, true), Ara5476::Guest.new("Bob", 1)]
moments = [Ara5476::Moment.new("19:00", "arrival"), Ara5476::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5476.tasks_done(tasks)}/#{tasks.size} (#{Ara5476.progress(Ara5476.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5476.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5476.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5476.budget_share(195.5, guests.size)}"
puts Ara5476.retrospective(moments, lang)
puts Ara5476.welcome("Allyson", lang)
