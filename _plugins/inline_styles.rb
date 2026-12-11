# The site's Content-Security-Policy (style-src 'self') makes browsers ignore
# inline style attributes. Turn the text alignment kramdown puts on table cells
# into a class, and drop any other inline style, which has no effect anyway.
module InlineStyles
  ALIGN = /\sstyle="text-align:\s*(left|center|right);?"/
  STYLE = /\sstyle=("[^"]*"|'[^']*')/

  def self.clean(html)
    html.gsub(ALIGN) { " class=\"text-#{$1}\"" }.gsub(STYLE, "")
  end
end

Jekyll::Hooks.register [:pages, :documents], :post_render do |doc|
  doc.output = InlineStyles.clean(doc.output) if doc.output && doc.output_ext == ".html"
end
