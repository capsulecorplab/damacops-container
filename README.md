# damacops-container

Docs-as-Models-as-Code Ops Container

## podman

To build podman image, run:

```bash
podman build -t damacops-container .
```

To test the podman container, `cd` into the directory you want to mount to the container and run:

```bash
podman run -v ./:/app damacops-container gen-yaml --help
podman run -v ./:/app damacops-container linkml-validate --help
podman run -v ./:/app damacops-container myst --help
podman run -v ./:/app damacops-container pdflatex --help
```
