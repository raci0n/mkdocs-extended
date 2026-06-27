FROM squidfunk/mkdocs-material:latest

# Install plugins
RUN pip install \
    mkdocs-drawio \
    mkdocs-print-site-plugin \
    mkdocs-git-revision-date-localized-plugin

COPY config/mkdocs.yml /docs/mkdocs.yml
COPY docs/ /docs/docs/

WORKDIR /docs
