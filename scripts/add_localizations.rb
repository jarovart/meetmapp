# scripts/add_localizations.rb
require 'xcodeproj'

project = Xcodeproj::Project.open('ios/Runner.xcodeproj')
target = project.targets.find { |t| t.name == 'Runner' }
runner_group = project.main_group['Runner']

group = runner_group.children.find { |c| c.display_name == 'InfoPlist.strings' }
group ||= runner_group.new_variant_group('InfoPlist.strings')

%w[en de].each do |lang|
  next if group.children.any? { |c| c.name == lang }
  ref = group.new_reference("#{lang}.lproj/InfoPlist.strings")
  ref.name = lang
end

unless target.resources_build_phase.files_references.include?(group)
  target.resources_build_phase.add_file_reference(group)
end

project.root_object.known_regions |= %w[en de]
project.save