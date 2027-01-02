# frozen_string_literal: true

## Automatically add id tags to list items that are formatted like one
## of the following:
# - **<Summary:** Details
# - *<Summary:* Details
# - [Summary][]: Details
# - [Summary](URL): Details

def auto_anchor(content)
    content.gsub!(/^ *- .*/) do |string|
      ## Find shortest match for **bold**, *italics*, or [markdown][links]
      title = string.match(/\*\*.*?\*\*|\*.*?\*|\[.*?\][(\[]/).to_s

      if title.empty?
        ## No match, pass item through unchanged
        string
      else
        slug = generate_slug(title)
        id_prefix = "- {:#{slug} .anchor-list} <a href=\"#{slug}\" class=\"anchor-list-link\">●</a>"
        string.sub!(/-/, id_prefix)
      end
    end
end

## Run automatically on all documents
Jekyll::Hooks.register :documents, :pre_render do |post|
  ## Don't process documents if YAML headers say: "auto_id: false" or
  ## we're formatting for email
  unless post.data["auto_id"] == false || ENV['JEKYLL_ENV'] == 'email'
    auto_anchor(post.content)
  end
end

## Add hover anchor links to headings that already have an id attribute
Jekyll::Hooks.register [:documents, :pages], :post_render do |doc|
  next if doc.data["auto_id"] == false || ENV['JEKYLL_ENV'] == 'email'
  next unless doc.output_ext == ".html"

  doc.output.gsub!(%r{<(h[2-6])\b([^>]*\bid="([^"]+)"[^>]*)>(.*?)</\1>}m) do
    tag = Regexp.last_match(1)
    attrs = Regexp.last_match(2)
    id = Regexp.last_match(3)
    inner = Regexp.last_match(4)
    if inner.include?('anchor-heading-link')
      Regexp.last_match(0)
    else
      %(<#{tag}#{attrs}><a href="##{id}" class="anchor-heading-link" aria-label="Link to this section">#</a>#{inner}</#{tag}>)
    end
  end
end

## Block filter that provides {% auto_anchor %}{% endauto_anchor %} for
## use on {% include %} files
module Jekyll
  class RenderAutoAnchor < Liquid::Block

    def render(context)
      text = super
      text = auto_anchor(text)
      text = Liquid::Template.parse(text)
      text.render(@context)
    end

  end
end

Liquid::Template.register_tag('auto_anchor', Jekyll::RenderAutoAnchor)

