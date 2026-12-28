# Command-line demo for ARA 5593 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5593"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5593.summary(lang)
puts Ara5593.privacy_note(lang)
puts
puts "== Ideas =="
Ara5593::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5593.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5593.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5593.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5593::Task.new("venue", true), Ara5593::Task.new("cake")]
guests = [Ara5593::Guest.new("Ana", 1, true), Ara5593::Guest.new("Bob", 1)]
moments = [Ara5593::Moment.new("19:00", "arrival"), Ara5593::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5593.tasks_done(tasks)}/#{tasks.size} (#{Ara5593.progress(Ara5593.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5593.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5593.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5593.budget_share(195.5, guests.size)}"
puts Ara5593.retrospective(moments, lang)
puts Ara5593.welcome("Allyson", lang)
