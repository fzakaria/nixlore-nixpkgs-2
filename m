From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Imprecise meta.position with buildFHSEnv
Date: Fri, 07 Jul 2023 16:26:24 +0000
Message-ID: <242093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242093
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/242091

> Uh, also while checking, in search.nixos.org the source link for davinci-resolve points to [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L226) instead of [here](https://github.com/NixOS/nixpkgs/blob/73d174c62ba412c79358895282b6ecee9497469a/pkgs/applications/video/davinci-resolve/default.nix#L30)

If you search for the package in [`23.05`](https://search.nixos.org/packages?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=davinci) its fine but [`unstable`](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=davinci) points to `build-fhsenv-bubblewrap`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242093
