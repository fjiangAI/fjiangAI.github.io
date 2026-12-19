# frozen_string_literal: true
require 'yaml'

def read_data(name)
  file = "_data/#{name}.yml"
  YAML.safe_load_file(file) || abort("#{file}: empty file")
end

def required(row, fields, where)
  fields.each do |key|
    value = row[key]
    abort("#{where}: missing #{key}") if value.nil? || value.to_s.strip.empty?
  end
end

def bilingual(row, where)
  abort("#{where}: expected zh and en") unless row.is_a?(Hash)
  required(row, %w[zh en], where)
end

def rows(key)
  list = read_data(key)
  abort("_data/#{key}.yml: expected a list") unless list.is_a?(Array)
  list.each_with_index { |row, index| yield row, "_data/#{key}.yml item #{index + 1}" }
end

profile = read_data('profile')
%w[name position supervisor university institute intro background research_summary].each do |key|
  bilingual(profile[key], "profile.yml #{key}")
end
required(profile, %w[short_name email github googlescholar anthology faculty avatar], 'profile.yml')
abort('profile.yml: avatar not found in images/') unless File.file?(File.join('images', profile['avatar']))

recruitment = read_data('recruitment')
required(recruitment, %w[subject paragraphs], 'recruitment.yml')
bilingual(recruitment['button'], 'recruitment.yml button')
recruitment['paragraphs'].each { |row| bilingual(row, 'recruitment.yml paragraphs') }
services = read_data('services')
%w[committees reviewing].each { |key| bilingual(services[key], "services.yml #{key}") }
labels = read_data('labels')
abort('labels.yml: zh and en keys differ') unless labels['en'].keys.sort == labels['zh'].keys.sort

%w[education experience grants].each do |key|
  rows(key) do |row, where|
    bilingual(row['date'], "#{where} date")
    if row.key?('current') && ![true, false].include?(row['current'])
      abort("#{where}: current must be a boolean")
    end
    next if key == 'experience' && row['current']
    bilingual(row, where)
    bilingual(row['role'], "#{where} role") if key == 'experience'
  end
end

%w[teaching resources awards updates].each do |key|
  rows(key) do |row, where|
    bilingual(row, where)
    required(row, %w[url], where) if key == 'resources'
    required(row, %w[year], where) if key == 'awards'
    if key == 'updates' && !row['month'].to_s.match?(/\A\d{4}-(0[1-9]|1[0-2])\z/)
      abort("#{where}: month must be YYYY-MM")
    end
  end
end

rows('topics') do |row, where|
  %w[title text].each { |key| bilingual(row[key], "#{where} #{key}") }
  required(row, %w[icon projects], where)
end

rows('papers') do |row, where|
  required(row, %w[year venue title authors], where)
  abort("#{where}: use an unquoted four-digit year") unless (1000..9999).include?(row['year'])
  %w[accepted featured].each do |key|
    abort("#{where}: #{key} must be a boolean") if row.key?(key) && ![true, false].include?(row[key])
  end
end
puts 'Profile data OK'
