require "yaml"

skills_dir = File.expand_path("../skills", __dir__)
skill_dirs = Dir.glob(File.join(skills_dir, "*/")).sort
abort "No skill folders found in #{skills_dir}" if skill_dirs.empty?

errors = []
skill_dirs.each do |skill_dir|
  name = File.basename(skill_dir)
  label = "skills/#{name}/SKILL.md"
  path = File.join(skill_dir, "SKILL.md")
  unless File.file?(path)
    errors << "#{label}: missing file"
    next
  end

  lines = File.readlines(path, chomp: true, encoding: "UTF-8")
  opening = lines.shift
  closing = lines.index("---")
  unless opening == "---" && closing
    errors << "#{label}: missing YAML front matter"
    next
  end

  begin
    metadata = YAML.safe_load(lines.first(closing).join("\n"), filename: label)
  rescue Psych::Exception => error
    errors << error.message
    next
  end

  unless metadata.is_a?(Hash)
    errors << "#{label}: front matter must be a YAML mapping"
    next
  end

  errors << "#{label}: name must match the folder name #{name}" unless metadata["name"] == name
  description = metadata["description"]
  unless description.is_a?(String) && !description.strip.empty?
    errors << "#{label}: description must be a nonempty string"
  end
end

abort errors.join("\n") unless errors.empty?
puts "Validated front matter for #{skill_dirs.length} skills."
