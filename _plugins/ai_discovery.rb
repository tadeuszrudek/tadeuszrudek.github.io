require 'cgi'
require 'open3'

# Helpers that make the site easier for search engines and AI tools to read:
#  * last_modified_at from git history (used by jekyll-sitemap and JSON-LD)
#  * llms-full.txt, the full text of every page and post in one plain-text file
module AiDiscovery
  def self.git_date(path)
    out, status = Open3.capture2('git', 'log', '-1', '--format=%cI', '--', path)
    status.success? && !out.strip.empty? ? Time.parse(out.strip) : nil
  rescue StandardError
    nil
  end

  # Rendered HTML of <main> → readable plain text with Markdown-style headings.
  def self.to_text(html)
    main = html[%r{<main[^>]*>(.*)</main>}m, 1] || html
    main = main.gsub(/<!--.*?-->/m, '')
               .gsub(%r{<(script|style|pre|button|svg)[^>]*>.*?</\1>}m, '')
               .gsub(/<div class="(pub-collapse|carousel-indicators)"[^>]*>.*?<\/div>/m, '')
    main = main.gsub(/<h([1-4])[^>]*>/) { "\n\n#{'#' * (Regexp.last_match(1).to_i + 1)} " }
               .gsub(/<li[^>]*>/, "\n- ")
               .gsub(%r{</(p|div|h[1-6]|ul|ol|li|tr)>|<br\s*/?>}, "\n")
               .gsub(/<a [^>]*href="(http[^"]+)"[^>]*>(.*?)<\/a>/m) { "#{Regexp.last_match(2)} (#{Regexp.last_match(1)})" }
               .gsub(/<[^>]+>/, '')
    CGI.unescapeHTML(main).gsub(/[ \t]+/, ' ').gsub(/ *\n */, "\n").gsub(/\n{3,}/, "\n\n").strip
  end
end

Jekyll::Hooks.register :site, :post_read do |site|
  (site.pages + site.posts.docs).each do |doc|
    next if doc.data['last_modified_at']
    path = doc.respond_to?(:path) ? doc.path : nil
    date = path && AiDiscovery.git_date(path)
    doc.data['last_modified_at'] = date if date
  end
end

Jekyll::Hooks.register :site, :post_write do |site|
  url = site.config['url'].to_s + site.config['baseurl'].to_s
  order = %w[/ /about/ /research/ /publications/ /talks/ /teaching/ /team/ /tools/]
  pages = order.filter_map { |u| site.pages.find { |p| p.url == u } }
  out = +"# #{site.config['name']} — full site text\n\n"
  out << "> #{site.config['description']}\n\n"
  out << "Source: #{url}/ · Summary: #{url}/llms.txt · Generated: #{site.time.strftime('%Y-%m-%d')}\n"
  pages.each do |p|
    out << "\n\n---\n\n# #{p.data['title']} (#{url}#{p.url})\n\n#{AiDiscovery.to_text(p.output.to_s)}\n"
  end
  out << "\n\n---\n\n# Blog posts\n"
  site.posts.docs.reverse.each do |post|
    out << "\n\n---\n\n## #{post.data['title']}\n\nURL: #{url}#{post.url}\nDate: #{post.date.strftime('%Y-%m-%d')}\n"
    out << "Summary: #{post.data['description']}\n" if post.data['description']
    body = AiDiscovery.to_text(post.output.to_s).sub(/\A#+ [^\n]*\n+[^\n]*\n/, '')
    out << "\n#{body}\n"
  end
  File.write(File.join(site.dest, 'llms-full.txt'), out)
end
