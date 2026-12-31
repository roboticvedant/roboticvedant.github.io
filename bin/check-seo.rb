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
  abort "Expected one main heading on #{url}" unless page.css("h1").size == 1
  abort "Missing author in title on #{url}" unless page.title.include?("Vedant Naik")
  canonicals = page.css('link[rel="canonical"]').map { |link| link["href"] }
  abort "Wrong canonical for #{url}" unless canonicals == [url]
  abort "Missing description on #{url}" if page.at_css('meta[name="description"]')&.[]("content").to_s.strip.empty?
  abort "Missing image alt on #{url}" unless page.css("img:not([alt])").empty?
  page.css("a[href], img[src]").each do |element|
    link = element["href"] || element["src"]
    next unless link.start_with?("/") && !link.start_with?("//")

    target = link.split(/[?#]/).first
    target += "index.html" if target.end_with?("/")
    abort "Broken link on #{url}: #{link}" unless File.file?(root + target)
  end

  data = page.css('script[type="application/ld+json"]').map { |script| JSON.parse(script.text) }
  abort "Missing structured data on #{url}" if data.empty?
  if url.start_with?("#{home}projects/") && url != "#{home}projects/"
    article = data.find { |item| item["@type"] == "Article" }
    abort "Check project byline on #{url}" unless article&.dig("author", "url") == home
  end
  next unless url == home

  %w[Person WebSite].each do |type|
    entity = data.find { |item| item["@type"] == type }
    abort "Check #{type} name and URL" unless entity && entity["name"] == "Vedant Naik" && entity["url"] == home
  end
end

resume = JSON.parse(File.read("#{root}/assets/json/resume.json"))
abort "Remove phone number from public résumé" if resume.fetch("basics").key?("phone")
%w[Vedant_Naik_CV.pdf Vedant_Naik_Resume.pdf].each do |file|
  # hyperref can write the title as octal-escaped UTF-16, so decode it first.
  title = File.binread("#{root}/assets/pdf/#{file}")[%r{/Title\s*\((.*?)\)}m, 1].to_s
  title = title.gsub(/\\(\d{3})/) { $1.oct.chr }.delete("\0")
  abort "Missing name in the title of #{file}" unless title.include?("Vedant Naik")
end
puts "Checked metadata for #{urls.size} sitemap entries."
