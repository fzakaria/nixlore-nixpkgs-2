From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape: 1.0.2 -> 1.1
Date: Tue, 25 May 2021 05:42:13 +0000
Message-ID: <124333.c847551494@nixpkgs.nixlore.dev>
In-Reply-To: <124333@nixpkgs.nixlore.dev>
References: <124333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124333#issuecomment-847551494
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124333` at a327d40b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnome.gnome-documents
- spring
- springLobby

  47 packages skipped due to time constraints:

- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- bibata-cursors
- bibata-cursors-translucent
- bibata-extra-cursors
- btrbk
- capitaine-cursors
- ...

  1 package built successfully:

- inkscape

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/graphics/inkscape/default.nix:8:3:
```
  |
8 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 124333` at a327d40b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnome.gnome-documents
- spring
- springLobby

  41 packages skipped due to time constraints:

- adapta-gtk-theme
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- bibata-cursors
- bibata-cursors-translucent
- bibata-extra-cursors
- btrbk
- capitaine-cursors
- ...

  1 package built successfully:

- inkscape

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/graphics/inkscape/default.nix:8:3:
```
  |
8 | , fetchpatch
  |   ^
```
