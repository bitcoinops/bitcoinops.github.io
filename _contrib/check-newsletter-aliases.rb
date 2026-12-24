# frozen_string_literal: true

require "date"
require "json"
require "nokogiri"
require "uri"
require "yaml"

# Verify the actual destination, not just that the alias count matches.
# A link to the wrong issue or language would still pass HTML-Proofer.
def check_alias(path, target, redirects)
  url = redirects.fetch(path) { abort "Missing newsletter alias #{path}" }
  abort "#{path} should point to #{target}, got #{url}" unless URI(url).path == target
  page = Nokogiri::HTML(File.read("_site#{path}.html"))
  canonical = page.at_css('link[rel="canonical"]')&.[]("href")
  refresh = page.at_css('meta[http-equiv="refresh"]')&.[]("content")
  unless canonical == url && refresh == "0; url=#{url}" && File.file?("_site#{target}index.html")
    abort "Invalid newsletter redirect #{path} -> #{url}"
  end
end

redirects = JSON.parse(File.read("_site/redirects.json"))
posts = Dir["_posts/**/*.md"].filter_map do |file|
  data = YAML.safe_load_file(file, permitted_classes: [Date, Time])
  data if data.is_a?(Hash) && data["layout"] == "newsletter"
end
numbers = {}
posts.each do |post|
  next unless post["lang"] == "en"

  numbers[post.fetch("permalink")] = post.fetch("title").match(/#(\d+)\b/)[1]
end

posts.each do |post|
  target = post.fetch("permalink")
  lang = post.fetch("lang")
  number = numbers.fetch(target.sub(%r{^/#{lang}/}, "/en/"))
  check_alias("/#{lang}/newsletters/#{number}", target, redirects)
  next unless lang == "en"

  # A page such as /404.html can already occupy the short path.
  path = "/#{number}"
  unless redirects.key?(path)
    next if File.file?("_site#{path}/index.html") || File.file?("_site#{path}")
    if File.file?("_site#{path}.html")
      page = Nokogiri::HTML(File.read("_site#{path}.html"))
      next unless page.at_css('meta[http-equiv="refresh"]')
    end
  end
  check_alias(path, target, redirects)
end
unless File.file?("_site/404.html") && !redirects.key?("/404")
  abort "The site's 404 page is missing or was replaced"
end
