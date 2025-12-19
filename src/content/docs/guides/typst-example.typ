#metadata(
  (
    title: "Typst Example",
    description: "An example page in Typst",
  )
)<frontmatter>

// https://blog.overflow.cat/posts/typst-jsx/
#let jsxs = s => html.elem("script", attrs: ("data-jsx": s))
#let jsx = cb => html.elem("script", attrs: ("data-jsx": cb.text))

// https://github.com/typst/typst/issues/721#issuecomment-2817289426
#show math.equation.where(block: false): it => {
  html.elem("span", attrs: (role: "math"), html.frame(it))
}
#show math.equation.where(block: true): it => {
  html.elem("figure", attrs: (role: "math"), html.frame(it))
}

#jsx[```jsx
import AnchorHeading from '@astrojs/starlight/components/AnchorHeading.astro';
```]

// https://stackoverflow.com/questions/1053902/how-to-convert-a-title-to-a-url-slug-in-jquery#1054862
#let convertToSlug = (text) => {
  lower(text)
    .replace(regex("[^\w ]+"), "")
    .replace(regex(" +"), "-")
}

#show heading: it => block[
  #jsxs("<AnchorHeading level=\"" + str(it.level) + "\" id=\"" + convertToSlug(it.body.text) + "\">" + it.body.text + "</AnchorHeading>")
]


= Typst Example

== Math!

$ x^2 $

$ integral_(-180°)^(180°) integral_(-sqrt(7))^4 x^2 sin(theta) d x d theta $

Some more content.



