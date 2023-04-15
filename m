From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: add aarch64-darwin support
Date: Sat, 15 Apr 2023 01:34:44 +0000
Message-ID: <203310.c1509450664@nixpkgs.nixlore.dev>
In-Reply-To: <203310@nixpkgs.nixlore.dev>
References: <203310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203310#issuecomment-1509450664
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 203310` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- anki
- anki.dist
- anki.doc
- anki.man
- mnemosyne
- mnemosyne.dist
- qutebrowser-qt6
- qutebrowser-qt6.dist

  11 packages built:

- python310Packages.pyqt6-webengine
- python310Packages.pyqt6-webengine.dev
- python310Packages.pyqt6-webengine.dist
- python311Packages.pyqt6-webengine
- python311Packages.pyqt6-webengine.dev
- python311Packages.pyqt6-webengine.dist
- qt6.qtwebengine (qt6Packages.qtwebengine)
- qt6.qtwebengine.dev (qt6Packages.qtwebengine.dev)
- retext
- retext.dist
- stellarium
