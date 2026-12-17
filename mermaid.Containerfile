# podman build -f mermaid.Containerfile -t localhost/mermaid-cli-nvim .
FROM docker.io/minlag/mermaid-cli
# htmlLabels off so the SVG uses <text> instead of <foreignObject>, which
# rasterizers like ImageMagick (image.nvim's magick_cli) cannot render.
COPY mermaid.json /mermaid-config.json
ENTRYPOINT ["/home/mermaidcli/node_modules/.bin/mmdc", "-p", "/puppeteer-config.json", "-c", "/mermaid-config.json"]
