# Command-line demo for ARA 5783 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5783"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5783.summary(lang)
puts Ara5783.privacy_note(lang)
puts
puts "== Ideas =="
Ara5783::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5783.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5783.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5783.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5783::Task.new("venue", true), Ara5783::Task.new("cake")]
guests = [Ara5783::Guest.new("Ana", 1, true), Ara5783::Guest.new("Bob", 1)]
moments = [Ara5783::Moment.new("19:00", "arrival"), Ara5783::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5783.tasks_done(tasks)}/#{tasks.size} (#{Ara5783.progress(Ara5783.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5783.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5783.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5783.budget_share(195.5, guests.size)}"
puts Ara5783.retrospective(moments, lang)
puts Ara5783.welcome("Allyson", lang)
