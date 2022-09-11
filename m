From: "sheldonneuberger-sc" <sheldonneuberger-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblqr: fix compilation on x86_64_darwin
Date: Sun, 11 Sep 2022 23:18:56 +0000
Message-ID: <190741.c1243064772@nixpkgs.nixlore.dev>
In-Reply-To: <190741@nixpkgs.nixlore.dev>
References: <190741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190741#issuecomment-1243064772
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build ./nixpkgs -A liblqr1` succeeds on my aarch64-darwin box at revision 62020a5be1a4
