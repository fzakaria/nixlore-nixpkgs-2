From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: peek & peek is deprecated
Date: Wed, 09 Aug 2023 15:02:08 +0000
Message-ID: <247656.c1671583123@nixpkgs.nixlore.dev>
In-Reply-To: <247656@nixpkgs.nixlore.dev>
References: <247656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247656#issuecomment-1671583123
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command `nix-shell -I nixpkgs=. -p peek` successfully builds the peek package after I fetch the latest commit!

When the commit is available in `nixos-unstable` branch and there is no error when I run the same command(`nix-shell -p peek`) again, I'll close this issue.
