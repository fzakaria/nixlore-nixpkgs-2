From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: fix for darwin
Date: Sat, 17 Jul 2021 22:20:39 +0000
Message-ID: <130453.c881967251@nixpkgs.nixlore.dev>
In-Reply-To: <130453@nixpkgs.nixlore.dev>
References: <130453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130453#issuecomment-881967251
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130453` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gmic-qt-krita
- gnome.nautilus-python
- photoqt

  5 packages failed to build:

- merkaartor
- nomacs
- python38Packages.py3exiv2
- python39Packages.py3exiv2
- vimiv-qt

  10 packages built:

- cataract
- cataract-unstable
- darktable
- exiv2
- gegl
- gexiv2 (gnome.gexiv2)
- gimp (gimpPlugins.gimp)
- gimpPlugins.gmic (glimpsePlugins.gmic)
- glimpse (glimpsePlugins.gimp)
- gramps
