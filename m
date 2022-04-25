From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosmocore: 1.2.0 -> 1.6.0
Date: Mon, 25 Apr 2022 04:54:32 +0000
Message-ID: <170175.c1108077151@nixpkgs.nixlore.dev>
In-Reply-To: <170175@nixpkgs.nixlore.dev>
References: <170175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170175#issuecomment-1108077151
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 170175` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libosmocore

error: Function called without required argument "libusb" at /home/rick/.cache/nixpkgs-review/pr-170175/nixpkgs/pkgs/applications/misc/libosmocore/default.nix:6, did you mean "librsb", "libusb1" or "ibus"?
(use '--show-trace' to show detailed location information)
