From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fwupd: 1.7.2 -> 1.7.6
Date: Sat, 05 Mar 2022 12:56:20 +0000
Message-ID: <161935.c1059759302@nixpkgs.nixlore.dev>
In-Reply-To: <161935@nixpkgs.nixlore.dev>
References: <161935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161935#issuecomment-1059759302
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sadly, fwupd is not installed to bin, so we'll have to replace fwupdmgr-p2p.sh: in nix.

Done. `fwupd.tests` is now passing.
