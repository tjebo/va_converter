# Visual acuity converter

Source of <https://va-converter.com>: a Shiny app built on the
[eye](https://github.com/tjebo/eye) R package, running entirely in the browser
via [Shinylive](https://posit-dev.github.io/r-shinylive/) (webR). No server needed.

- `app/` – the Shiny app (`app.R`, markdown pages, `www/`)
- `.github/workflows/deploy.yaml` – on each push, exports the app with
  `shinylive::export("app", "site")` and publishes it to GitHub Pages

Preview locally:

```r
shinylive::export("app", "site")
httpuv::runStaticServer("site")
```
