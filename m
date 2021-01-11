From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plasma5: add kwinPackage option and kwin-lowlatency package
Date: Mon, 11 Jan 2021 16:25:14 +0000
Message-ID: <108987.c758066024@nixpkgs.nixlore.dev>
In-Reply-To: <108987@nixpkgs.nixlore.dev>
References: <108987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108987#issuecomment-758066024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108987` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- libsForQt512.kwin-lowlatency
- libsForQt514.kwin-lowlatency

1 package blacklisted:

- tests.nixos-functions.nixos-test

  2 packages failed to build and are new build failures:

- libsForQt5.kwin-lowlatency: log was empty
- (libsForQt515.kwin-lowlatency): log was empty
