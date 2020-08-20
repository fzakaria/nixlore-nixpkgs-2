From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: fix build for darwin
Date: Thu, 20 Aug 2020 05:13:37 +0000
Message-ID: <95826.r471252186@nixpkgs.nixlore.dev>
In-Reply-To: <95826@nixpkgs.nixlore.dev>
References: <95826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95826#pullrequestreview-471252186
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review on x86_64-darwin
```
15 package marked as broken and skipped:
ankisyncd deepin.qt5integration deepin.qt5platform-plugins melonDS nmon pysolfc qsynth qt-mobility qt-video-wlr qt3 qt4 qt5ct qtads quvi quvi_scripts

20 package failed to build:
anki mellowplayer merkaartor mnemosyne nmapsi4 plex-media-player python-qt python27Packages.pyside2 python27Packages.pyside2-tools python37Packages.pyside2 python37Packages.pyside2-tools python38Packages.pyside2 python38Packages.pyside2-tools qsyncthingtray qt5.full qt514.full qt514.qtwebengine qt514.qtwebview qutebrowser sl1-to-photon

7 package built:
ghostwriter python27Packages.pyqtwebengine python37Packages.pyqtwebengine python38Packages.pyqtwebengine qt5.qtwebengine qt5.qtwebview webmacs
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
