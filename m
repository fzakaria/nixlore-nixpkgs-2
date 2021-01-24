From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.umap-learn: 0.4.5 -> 0.5.0 (fix the build)
Date: Sun, 24 Jan 2021 14:52:41 +0000
Message-ID: <110688.c766360466@nixpkgs.nixlore.dev>
In-Reply-To: <110688@nixpkgs.nixlore.dev>
References: <110688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110688#issuecomment-766360466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110688` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python39Packages.scikit-tda
- python39Packages.umap-learn

  7 packages failed to build and are new build failures:

- python37Packages.pynndescent: log was empty
- python37Packages.scikit-tda: log was empty
- python37Packages.umap-learn: log was empty
- python38Packages.pynndescent: log was empty
- python38Packages.scikit-tda: log was empty
- python38Packages.umap-learn: log was empty
- python39Packages.pynndescent: log was empty

Segfaults in sandbox
