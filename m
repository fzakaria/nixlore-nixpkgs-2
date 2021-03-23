From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: 0.13.71 -> 0.13.72
Date: Tue, 23 Mar 2021 19:26:21 +0000
Message-ID: <117387.c805171620@nixpkgs.nixlore.dev>
In-Reply-To: <117387@nixpkgs.nixlore.dev>
References: <117387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117387#issuecomment-805171620
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117387` at 3f368a8d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- spark
- spring
- springLobby

  121 packages skipped due to time constraints:

- R
- adapta-gtk-theme
- apostrophe
- asciidoc-full
- asciidoc-full-with-plugins
- asymptote
- auctex
- autofs5
- btrbk
- ccache
- ...

  20 packages built successfully:

- alephone
- alephone-durandal
- alephone-eternal
- alephone-evil
- alephone-infinity
- alephone-marathon
- alephone-pathways-into-darkness
- alephone-pheonix
- alephone-red
- alephone-rubicon-x
- evince (gnome3.evince)
- gummi
- lua51Packages.luazip
- luaPackages.luazip (lua52Packages.luazip)
- lua53Packages.luazip
- luajitPackages.luazip
- mate.atril
- milkytracker
- texlive.combined.scheme-infraonly
- zziplib

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/zziplib/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 117387` at 3f368a8d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- asymptote
- gnome3.gnome-books
- gnome3.gnome-documents
- herwig
- polymake
- python38Packages.cnvkit
- python39Packages.cnvkit
- spark
- spring
- springLobby

  100 packages skipped due to time constraints:

- R
- adapta-gtk-theme
- alephone
- apostrophe
- asciidoc-full
- asciidoc-full-with-plugins
- auctex
- autofs5
- btrbk
- ccache
- ...

  10 packages built successfully:

- desmume
- evince (gnome3.evince)
- gummi
- lua51Packages.luazip
- luaPackages.luazip (lua52Packages.luazip)
- lua53Packages.luazip
- luajitPackages.luazip
- mate.atril
- texlive.combined.scheme-infraonly
- zziplib

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/zziplib/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
