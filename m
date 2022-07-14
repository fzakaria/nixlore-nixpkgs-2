From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: upgrade to 4.4.0 for aarch64-darwin and adjust patch
Date: Thu, 14 Jul 2022 13:24:19 +0000
Message-ID: <181446.c1184445517@nixpkgs.nixlore.dev>
In-Reply-To: <181446@nixpkgs.nixlore.dev>
References: <181446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181446#issuecomment-1184445517
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point, why can't we just drop `pkgs/development/libraries/libtiff/aarch64-darwin.nix` and use the regular `libtiff` on `aarch64-darwin`?
