# Run after the production build, so we check the minifier's output too.
require "json"
require "nokogiri"
require "uri"

root = File.expand_path("../_site", __dir__)
home = "https://roboticvedant.com/"
robots = File.readlines("#{root}/robots.txt", chomp: true)
abort "Missing robots.txt user agent" unless robots.include?("User-agent: *")

sitemaps = %w[sitemap.xml image-sitemap.xml].map do |file|
  abort "Missing #{file} in robots.txt" unless robots.include?("Sitemap: #{home}#{file}")
  Nokogiri::XML(File.read("#{root}/#{file}")) { |config| config.strict.nonet }
end

urls = sitemaps.first.xpath("//*[local-name()='loc']").map(&:text)
abort "Homepage missing from sitemap" unless urls.include?(home)
urls.each do |url|
  next unless url.end_with?("/", ".html")

  path = URI(url).path
  path += "index.html" if path.end_with?("/")
  page = Nokogiri::HTML5(File.read(root + path))
  canonicals = page.css('link[rel="canonical"]').map { |link| link["href"] }
  abort "Wrong canonical for #{url}" unless canonicals == [url]
  abort "Missing description on #{url}" if page.at_css('meta[name="description"]')&.[]("content").to_s.strip.empty?
  abort "Missing image alt on #{url}" unless page.css("img:not([alt])").empty?

  data = page.css('script[type="application/ld+json"]').map { |script| JSON.parse(script.text) }
  abort "Missing structured data on #{url}" if data.empty?
  next unless url == home

  %w[Person WebSite].each do |type|
    entity = data.find { |item| item["@type"] == type }
    abort "Check #{type} name and URL" unless entity && entity["name"] == "Vedant Naik" && entity["url"] == home
  end
end

resume = JSON.parse(File.read("#{root}/assets/json/resume.json"))
abort "Remove phone number from public résumé" if resume.fetch("basics").key?("phone")
puts "Checked metadata for #{urls.size} sitemap entries."
