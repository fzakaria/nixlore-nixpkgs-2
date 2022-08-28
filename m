From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] python310Packages.google-*: mass update
Date: Sun, 28 Aug 2022 14:22:50 +0000
Message-ID: <187800.c1229470313@nixpkgs.nixlore.dev>
In-Reply-To: <187800@nixpkgs.nixlore.dev>
References: <187800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187800#issuecomment-1229470313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm looking at [the derivation](https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/python-modules/apache-beam/default.nix?rgh-link-date=2022-08-28T13%3A44%3A11Z), but I'm not seeing that... How does it rely on scikit-learn?

You where looking at stable, so it probably only got introduced recently https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/apache-beam/default.nix#L41
