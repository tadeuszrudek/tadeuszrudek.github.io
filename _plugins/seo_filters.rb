# Liquid filters used by the structured-data templates.
module SeoFilters
  # Turn a BibTeX field into plain text: drop case-protecting braces,
  # unescape \& and convert --- / -- to dashes.
  def strip_bibtex(input)
    input.to_s.delete('{}').gsub('\&', '&').gsub('---', '—').gsub('--', '–').strip
  end
end

Liquid::Template.register_filter(SeoFilters)
