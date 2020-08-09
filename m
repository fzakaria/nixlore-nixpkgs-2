From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Sun, 09 Aug 2020 13:41:40 +0000
Message-ID: <94891.c671053550@nixpkgs.nixlore.dev>
In-Reply-To: <94891@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#issuecomment-671053550
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout what command do you run to build `dconf2nix`? I made the changes you suggested but I'm still not able to build it by running `nix-build -A dconf2nix` or `sudo nix-build -A dconf2nix.passthru.tests --option sandbox relaxed`.
