From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmicfg: 1.32.0 -> 1.34.0
Date: Mon, 17 Oct 2022 07:44:57 +0000
Message-ID: <196316.c1280429078@nixpkgs.nixlore.dev>
In-Reply-To: <196316@nixpkgs.nixlore.dev>
References: <196316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196316#issuecomment-1280429078
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @JackTheEngineer! Could you also add yourself to maintainers when you bump it next time (or right away)? I don't have any use for this package anymore so I'll remove myself.

For that you need to create two commits, one adding you to the maintainer list https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix and another one that adds your handle to this package https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/ipmicfg/default.nix#L33

Cheers!
