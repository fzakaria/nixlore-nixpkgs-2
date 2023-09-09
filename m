From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cachier: init at 2.2.1
Date: Sat, 09 Sep 2023 15:02:03 +0000
Message-ID: <254252.c1712531985@nixpkgs.nixlore.dev>
In-Reply-To: <254252@nixpkgs.nixlore.dev>
References: <254252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254252#issuecomment-1712531985
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [darwin failure](https://logs.ofborg.org/?key=nixos/nixpkgs.254252&attempt_id=1a0e3192-4eb9-4306-80a5-1793022e7d29) could be an [upstream issue](https://github.com/NixOS/nixpkgs/blob/4f77ea639305f1de0a14d9d41eef83313360638c/pkgs/development/python-modules/watchdog/default.nix#L96). Do i mark it broken, or just leave it?
