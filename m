From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qttools: disable clang-based c++ parser by default
Date: Sun, 25 Jun 2023 19:24:36 +0000
Message-ID: <239781.c1606227528@nixpkgs.nixlore.dev>
In-Reply-To: <239781@nixpkgs.nixlore.dev>
References: <239781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239781#issuecomment-1606227528
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 239781` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  40 packages failed to build:

- abracadabra
- beamerpresenter (beamerpresenter-mupdf)
- beamerpresenter-poppler
- citra-canary
- citra-nightly
- copyq
- cutemaze
- duckstation
- gpxsee-qt6
- haka
- jami
- kemai
- maskromtool
- mediaelch-qt6
- mozillavpn
- olive-editor
- ostinato
- pcsx2
- pineapple-pictures
- pokefinder
- punes-qt6
- python310Packages.pyside6
- python311Packages.pyside6
- qmmp
- qt6.full (qt6Packages.full)
- qt6.qttranslations (qt6Packages.qttranslations)
- qt6.qttranslations.dev (qt6Packages.qttranslations.dev)
- qt6Packages.kcoreaddons
- qt6Packages.kcoreaddons.bin
- qt6Packages.kcoreaddons.dev
- qt6Packages.qtkeychain
- qtcreator-qt6
- qucs-s
- stellarium
- syncplay
- texworks
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)
- yuzu-early-access
- yuzu-mainline

  15 packages built:

- bambootracker-qt6
- path-of-building
- qalculate-qt
- qownnotes
- qt6.qtdoc (qt6Packages.qtdoc)
- qt6.qttools (qt6Packages.qttools)
- qt6.qttools.dev (qt6Packages.qttools.dev)
- qt6.qttools.lupdate (qt6Packages.qttools.lupdate)
- qt6.qttools.qdoc (qt6Packages.qttools.qdoc)
- qt6Packages.qt6ct
- qt6Packages.qtstyleplugin-kvantum
- retext
- retext.dist
- zint
- zint.dev
