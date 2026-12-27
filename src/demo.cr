# Command-line demo for ARA 5245 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5245"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5245.summary(lang)
puts Ara5245.privacy_note(lang)
puts
puts "== Ideas =="
Ara5245::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5245.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5245.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5245.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5245::Task.new("venue", true), Ara5245::Task.new("cake")]
guests = [Ara5245::Guest.new("Ana", 1, true), Ara5245::Guest.new("Bob", 1)]
moments = [Ara5245::Moment.new("19:00", "arrival"), Ara5245::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5245.tasks_done(tasks)}/#{tasks.size} (#{Ara5245.progress(Ara5245.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5245.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5245.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5245.budget_share(195.5, guests.size)}"
puts Ara5245.retrospective(moments, lang)
puts Ara5245.welcome("Allyson", lang)
