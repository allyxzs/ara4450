# Command-line demo for ARA 4450 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4450"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4450.summary(lang)
puts Ara4450.privacy_note(lang)
puts
puts "== Ideas =="
Ara4450::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4450.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4450.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4450.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4450::Task.new("venue", true), Ara4450::Task.new("cake")]
guests = [Ara4450::Guest.new("Ana", 1, true), Ara4450::Guest.new("Bob", 1)]
moments = [Ara4450::Moment.new("19:00", "arrival"), Ara4450::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4450.tasks_done(tasks)}/#{tasks.size} (#{Ara4450.progress(Ara4450.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4450.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4450.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4450.budget_share(195.5, guests.size)}"
puts Ara4450.retrospective(moments, lang)
puts Ara4450.welcome("Allyson", lang)
