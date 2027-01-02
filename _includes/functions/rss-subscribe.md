{%- capture feed_path -%}{% include functions/feed-path.html %}{%- endcapture -%}
<p class="rss-subscribe">subscribe <a href="{{ feed_path | relative_url }}">via RSS</a></p>
