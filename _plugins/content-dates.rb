# jekyll-sitemap otherwise dates undated projects at build time. Include the
# content sources embedded in the overview pages as well as their Markdown.
require "open3"

Jekyll::Hooks.register :site, :post_read do |site|
  next unless File.exist?(File.join(site.source, ".git"))
  next unless system("git", "--version", out: File::NULL, err: File::NULL)

  dependencies = {
    "/" => %w[_bibliography/papers.bib _data/socials.yml],
    "/publications/" => %w[_bibliography/papers.bib],
    "/projects/" => %w[_projects],
    "/cv/" => %w[assets/json/resume.json cv-source _bibliography/papers.bib]
  }
  projects = site.collections.fetch("projects").docs
  pages = site.pages.select { |page| dependencies.key?(page.url) }
  (pages + projects).each do |page|
    paths = [page.relative_path, *dependencies[page.url]]
    stamp, _, status = Open3.capture3("git", "log", "-1", "--format=%cI", "--", *paths, chdir: site.source)
    page.data["last_modified_at"] = stamp.strip if status.success? && !stamp.strip.empty?
  end
end
