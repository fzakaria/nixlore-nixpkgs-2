From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[23.05]_tracker-miners:_3.5.0_=E2=86=92_3.5.3?=
Date: Tue, 10 Oct 2023 10:38:38 +0000
Message-ID: <260143.r1667204552@nixpkgs.nixlore.dev>
In-Reply-To: <260143@nixpkgs.nixlore.dev>
References: <260143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260143#pullrequestreview-1667204552
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me too: changelog is reasonable for a backport and some quick testing in my environment did not show any issue.

Result of `nixpkgs-review pr 260143` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages built:

- cinnamon.cinnamon-gsettings-overrides
- cinnamon.nemo-fileroller
- cinnamon.nemo-with-extensions
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- gnome-photos
- gnome-photos.installedTests
- gnome.file-roller
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-terminal
- gnome.nautilus
- gnome.nautilus-python
- gnome.nautilus-python.dev
- gnome.nautilus-python.devdoc
- gnome.nautilus-python.doc
- gnome.nautilus.dev
- gnome.nautilus.devdoc
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- pantheon.file-roller-contract
- phosh
- phosh-mobile-settings
- tracker-miners

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
