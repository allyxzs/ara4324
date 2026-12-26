# Command-line demo for ARA 4324 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4324"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4324.summary(lang)
puts Ara4324.privacy_note(lang)
puts
puts "== Ideas =="
Ara4324::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4324.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4324.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4324.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4324::Task.new("venue", true), Ara4324::Task.new("cake")]
guests = [Ara4324::Guest.new("Ana", 1, true), Ara4324::Guest.new("Bob", 1)]
moments = [Ara4324::Moment.new("19:00", "arrival"), Ara4324::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4324.tasks_done(tasks)}/#{tasks.size} (#{Ara4324.progress(Ara4324.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4324.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4324.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4324.budget_share(195.5, guests.size)}"
puts Ara4324.retrospective(moments, lang)
puts Ara4324.welcome("Allyson", lang)
