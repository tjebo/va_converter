// The app runs inside a frame (Shinylive), and many sites refuse to load in one.
// Open all external links in a new tab instead.
$(document).on("click", "a[href^='http']", function() {
    this.target = "_blank";
    this.rel = "noopener";
});
