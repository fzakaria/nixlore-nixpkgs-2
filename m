From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maestral-gui: 1.3.1 -> 1.4.2
Date: Tue, 16 Feb 2021 21:14:08 +0000
Message-ID: <113211.c780121717@nixpkgs.nixlore.dev>
In-Reply-To: <113211@nixpkgs.nixlore.dev>
References: <113211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113211#issuecomment-780121717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113211` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- pympress

  2 packages failed to build and already failed to build on hydra master:

- maestral: log was empty
- octoprint: log was empty

  41 packages failed to build and are new build failures:

- archivy: log was empty
- aws-sam-cli: log was empty
- coconut: log was empty
- (python38Packages.coconut): log was empty
- hovercraft: log was empty
- (python38Packages.maestral): log was empty
- markdown-pp: log was empty
- python37Packages.Nikola: log was empty
- python37Packages.coconut: log was empty
- python37Packages.desktop-notifier: log https://termbin.com/ak0s <https://termbin.com/ak0s>
- python37Packages.easywatch: log was empty
- python37Packages.labelbox: log was empty
- python37Packages.lektor: log was empty
- python37Packages.maestral: log was empty
- python37Packages.ndjson: log was empty
- python37Packages.pytest-watch: log was empty
- python37Packages.staticjinja: log was empty
- python37Packages.watchdog: log https://termbin.com/mm0q <https://termbin.com/mm0q>
- python38Packages.Nikola: log was empty
- python38Packages.desktop-notifier: log https://termbin.com/zbut <https://termbin.com/zbut>
- python38Packages.easywatch: log was empty
- python38Packages.labelbox: log was empty
- python38Packages.lektor: log was empty
- python38Packages.ndjson: log was empty
- python38Packages.pytest-watch: log was empty
- staticjinja: log was empty
- (python38Packages.staticjinja): log was empty
- python38Packages.watchdog: log https://termbin.com/fm1d <https://termbin.com/fm1d>
- python39Packages.Nikola: log was empty
- python39Packages.coconut: log was empty
- python39Packages.desktop-notifier: log https://termbin.com/6llw <https://termbin.com/6llw>
- python39Packages.easywatch: log was empty
- python39Packages.labelbox: log was empty
- python39Packages.lektor: log was empty
- python39Packages.maestral: log was empty
- python39Packages.ndjson: log was empty
- python39Packages.pytest-watch: log was empty
- python39Packages.staticjinja: log was empty
- python39Packages.watchdog: log https://termbin.com/z6fi <https://termbin.com/z6fi>
- streamlit: log was empty
- topydo: log was empty

6 packages built:

- python37Packages.survey
- python37Packages.wrapio
- python38Packages.survey
- python38Packages.wrapio
- python39Packages.survey
- python39Packages.wrapio
