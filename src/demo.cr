# Command-line demo for ARA 4088 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4088"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4088.summary(lang)
puts Ara4088.privacy_note(lang)
puts
puts "== Ideas =="
Ara4088::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4088.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4088.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4088.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4088::Task.new("venue", true), Ara4088::Task.new("cake")]
guests = [Ara4088::Guest.new("Ana", 1, true), Ara4088::Guest.new("Bob", 1)]
moments = [Ara4088::Moment.new("19:00", "arrival"), Ara4088::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4088.tasks_done(tasks)}/#{tasks.size} (#{Ara4088.progress(Ara4088.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4088.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4088.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4088.budget_share(195.5, guests.size)}"
puts Ara4088.retrospective(moments, lang)
puts Ara4088.welcome("Allyson", lang)
