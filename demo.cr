# Command-line demo for ARA 4420 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4420"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4420.summary(lang)
puts Ara4420.privacy_note(lang)
puts
puts "== Ideas =="
Ara4420::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4420.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4420.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4420.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4420::Task.new("venue", true), Ara4420::Task.new("cake")]
guests = [Ara4420::Guest.new("Ana", 1, true), Ara4420::Guest.new("Bob", 1)]
moments = [Ara4420::Moment.new("19:00", "arrival"), Ara4420::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4420.tasks_done(tasks)}/#{tasks.size} (#{Ara4420.progress(Ara4420.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4420.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4420.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4420.budget_share(195.5, guests.size)}"
puts Ara4420.retrospective(moments, lang)
puts Ara4420.welcome("Allyson", lang)
