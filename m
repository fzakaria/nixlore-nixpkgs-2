From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Tue, 14 Dec 2021 23:44:16 +0000
Message-ID: <150595.c994143802@nixpkgs.nixlore.dev>
In-Reply-To: <150595@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#issuecomment-994143802
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 150595` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- qgis
- qgis-unwrapped

  11 packages built:

- qscintilla (libsForQt5.qscintilla)
- libsForQt512.qscintilla
- libsForQt514.qscintilla
- octaveFull
- openscad
- ovito
- python38Packages.qscintilla (python38Packages.qscintilla-qt5)
- python39Packages.qscintilla (python39Packages.qscintilla-qt5)
- qscintilla-qt4
- tora
- tortoisehg
