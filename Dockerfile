# Use the official Nix package manager image
FROM docker.io/nixos/nix:2.36.1

# Update the channel
RUN nix-channel --update

# Install system-level dependencies
RUN nix-env -iA nixpkgs.nodejs \
               nixpkgs.python3 \
               nixpkgs.python3Packages.pip \
               nixpkgs.yq \
               nixpkgs.texlive.combined.scheme-small \
               nixpkgs.gcc \
               nixpkgs.patchelf \
               nixpkgs.bash

# Symlink bash binary from Nix profile to /bin/bash
RUN ln -s $(which bash) /bin/bash

# Update npm
RUN npm install -g npm@11.21.3

# Create a virtual environment for Python tools
RUN python3 -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

# Install linkml and mystmd
RUN pip install --no-cache-dir linkml==1.10.0 mystmd

# Patch problematic binaries
RUN LIB_PATH=$(dirname $(find /nix/store -name "libstdc++.so.6" | head -n 1)) && \
    find /opt/venv -name "*.so" -exec patchelf --set-rpath "$LIB_PATH" {} \;

WORKDIR /app

# Now that the symlink exists, /bin/bash is a valid path
CMD ["/bin/bash"]
