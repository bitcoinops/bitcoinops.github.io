# frozen_string_literal: true

require "set"

# Add /<lang>/newsletters/371 for each available translation and /371
# for the English issue. Let jekyll-redirect-from write the redirects.
# See https://github.com/bitcoinops/bitcoinops.github.io/issues/2723
class NewsletterNumberAliases < Jekyll::Generator
  priority :high # before jekyll-redirect-from

  def generate(site)
    newsletters = site.posts.docs.select { |post| post.data["type"] == "newsletter" }

    # Translated titles use different numbering conventions (e.g. Czech
    # "č. 409"). Match them by the date of the original English issue.
    numbers = {}
    newsletters.each do |post|
      next unless post.data["lang"] == "en"

      # Year-in-review titles continue after the number.
      number = post.data["title"].to_s[/#(\d+)\b/, 1]
      date = post.date.to_date
      if !number || numbers.key?(date)
        raise Jekyll::Errors::FatalException, "Missing or ambiguous newsletter number for #{post.path}"
      end
      numbers[date] = number
    end

    # An existing page (notably /404.html), post, file or redirect wins
    # over a generated shortcut. Treat /371, /371.html and /371/ alike.
    taken = Set.new
    (site.pages + site.docs_to_write + site.static_files).each do |item|
      ([item.url] + Array(item.data["redirect_from"])).each do |url|
        taken << "/#{url.delete_prefix('/').sub(%r{(?:/index\.html|\.html|/)\z}, '')}"
      end
    end

    newsletters.each do |post|
      number = numbers[post.date.to_date]
      lang = post.data["lang"]
      next unless number && lang

      paths = ["/#{lang}/newsletters/#{number}"]
      paths << "/#{number}" if lang == "en"
      post.data["redirect_from"] = Array(post.data["redirect_from"]) + paths.select { |path| taken.add?(path) }
    end
  end
end
