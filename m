From: "liamwhite" <liamwhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Wed, 16 Jun 2021 01:34:15 +0000
Message-ID: <126141.c861941992@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-861941992
X-GitHub-Login: liamwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Curious if flakification efforts of `nixos-install` caused some regressions.

Maybe, but it can be reproduced without using nixos-install at all. See nix bug: https://github.com/NixOS/nix/issues/4912
