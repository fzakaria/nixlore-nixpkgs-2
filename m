From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 21 Nov 2022 09:31:37 +0000
Message-ID: <202015.c1321760131@nixpkgs.nixlore.dev>
In-Reply-To: <202015@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#issuecomment-1321760131
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202015` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- beamerpresenter
- beamerpresenter-mupdf
- beamerpresenter-poppler
- cutemaze
- python310Packages.pyqt6
- python310Packages.pyqt6-webengine
- python39Packages.pyqt6
- python39Packages.pyqt6-webengine
- qMasterPassword
- qt6Packages.quazip
- qutebrowser-qt6
- stellarium

  6 packages built:

- ladybird
- qt6.qtbase (qt6Packages.qtbase)
- qt6Packages.poppler
- unixODBCDrivers.mariadb
- unixODBCDrivers.psql
- unixODBCDrivers.sqlite
