From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Tue, 14 Dec 2021 22:47:06 +0000
Message-ID: <150595.c994112918@nixpkgs.nixlore.dev>
In-Reply-To: <150595@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#issuecomment-994112918
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 150595` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- qscintilla-qt4

  1 package failed to build:

- openscad

  6 packages built:

- qscintilla (libsForQt5.qscintilla)
- libsForQt514.qscintilla
- libsForQt515.qscintilla (plasma5Packages.qscintilla)
- octaveFull
- python38Packages.qscintilla (python38Packages.qscintilla-qt5)
- python39Packages.qscintilla (python39Packages.qscintilla-qt5)
