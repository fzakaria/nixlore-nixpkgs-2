From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xplr: 0.20.2 -> 0.21.1
Date: Mon, 24 Apr 2023 14:36:46 +0000
Message-ID: <227836.r1398162182@nixpkgs.nixlore.dev>
In-Reply-To: <227836@nixpkgs.nixlore.dev>
References: <227836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227836#pullrequestreview-1398162182
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me!

I do wonder if it should be moved around to the applications/file-managers section in `all-packages.nix` (https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/top-level/all-packages.nix#L2457), but also the `all-packages.nix` file is a complete mess so it's not like leaving it there is worse than before
