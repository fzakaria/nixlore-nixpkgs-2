From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-gtk: 5.0.14 -> 5.0.15
Date: Sun, 26 Jun 2022 03:35:25 +0000
Message-ID: <179099.c1166409847@nixpkgs.nixlore.dev>
In-Reply-To: <179099@nixpkgs.nixlore.dev>
References: <179099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179099#issuecomment-1166409847
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/fcitx/fcitx5-gtk/pull/18, can we cleanup those `NIX_CFLAGS_COMPILE`?

https://github.com/NixOS/nixpkgs/blob/a1d6df4f81f4c425490587dd6ebf58321bf157e6/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix#L64-L67
