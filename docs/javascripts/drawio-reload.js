// Re-initialise draw.io diagrams after MkDocs instant navigation reloads the page content
document$.subscribe(function () {
  if (typeof GraphViewer !== "undefined") {
    GraphViewer.processElements();
  }
});
