From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] openssl_1_0_2: drop
Date: Sat, 16 Apr 2022 22:15:37 +0000
Message-ID: <150880.c1100762991@nixpkgs.nixlore.dev>
In-Reply-To: <150880@nixpkgs.nixlore.dev>
References: <150880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150880#issuecomment-1100762991
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see #168977, this commit breaks `pkgs.darwin.network_cmds` on my system.

Cc: @matthewbauer who maintains that package.
