From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: init at 0.6.1
Date: Fri, 12 Aug 2022 20:31:38 +0000
Message-ID: <172385.r1071741759@nixpkgs.nixlore.dev>
In-Reply-To: <172385@nixpkgs.nixlore.dev>
References: <172385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172385#pullrequestreview-1071741759
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this with `nix-shell -p radicle-cli -I nixpkgs=https://github.com/amesgen/nixpkgs/archive/refs/heads/init-radicle-cli.zip` and `rad` works, however `man rad` doesn't. Not sure if it has to be part of this PR, but that's probably up to somebody else.
