From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atop: Add defaultText to types.package options, Fix timing-related test failures.
Date: Sat, 22 May 2021 12:21:10 +0000
Message-ID: <123926.c846400591@nixpkgs.nixlore.dev>
In-Reply-To: <123926@nixpkgs.nixlore.dev>
References: <123926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123926#issuecomment-846400591
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what the build failure in `nixos-install-tools` above is supposed to mean? `nix build nixpkgs#nixos-install-tools -I nixpkgs=.` works locally here. Do you happen to know @7c6f434c
