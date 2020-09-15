From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino2: 2.1.7 -> 2.2.2
Date: Tue, 15 Sep 2020 01:21:35 +0000
Message-ID: <97914.c692403574@nixpkgs.nixlore.dev>
In-Reply-To: <97914@nixpkgs.nixlore.dev>
References: <97914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97914#issuecomment-692403574
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're updating, this package could use a little bit of formatting (e.g. ``nix-shell -p nixpkgs-fmt --run "nixpkgs-fmt ./pkgs/.../chatterino2/default.nix"``. Could also add ``meta.changelog = "https://github.com/Chatterino/chatterino2/blob/master/CHANGELOG.md";``
