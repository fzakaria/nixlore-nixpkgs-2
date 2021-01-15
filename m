From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Fri, 15 Jan 2021 19:41:11 +0000
Message-ID: <109235.c761159527@nixpkgs.nixlore.dev>
In-Reply-To: <109235@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#issuecomment-761159527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109235` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- libsForQt512.elisa
- libsForQt514.elisa

  21 packages failed to build and are new build failures:

- libsForQt5.elisa: log was empty
- (kdeApplications.elisa: log was empty
- ,libsForQt515.elisa): log was empty
- libsForQt5.phonon-backend-vlc: log was empty
- (libsForQt515.phonon-backend-vlc): log was empty
- libsForQt512.phonon-backend-vlc: log was empty
- libsForQt514.phonon-backend-vlc: log was empty
- libvlc: log https://termbin.com/pzpz <https://termbin.com/pzpz>
- megaglest: log was empty
- minitube: log was empty
- obs-move-transition: log was empty
- obs-ndi: log was empty
- obs-studio: log was empty
- obs-v4l2sink: log was empty
- obs-wlrobs: log was empty
- pympress: log was empty
- python37Packages.python-vlc: log was empty
- python38Packages.python-vlc: log was empty
- python39Packages.python-vlc: log was empty
- strawberry: log was empty
- tribler: log was empty

1 package built:

- vlc (vlc_qt5)
