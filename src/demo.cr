# Command-line demo for ARA 5408 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5408"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5408.summary(lang)
puts Ara5408.privacy_note(lang)
puts
puts "== Ideas =="
Ara5408::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5408.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5408.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5408.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5408::Task.new("venue", true), Ara5408::Task.new("cake")]
guests = [Ara5408::Guest.new("Ana", 1, true), Ara5408::Guest.new("Bob", 1)]
moments = [Ara5408::Moment.new("19:00", "arrival"), Ara5408::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5408.tasks_done(tasks)}/#{tasks.size} (#{Ara5408.progress(Ara5408.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5408.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5408.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5408.budget_share(195.5, guests.size)}"
puts Ara5408.retrospective(moments, lang)
puts Ara5408.welcome("Allyson", lang)
