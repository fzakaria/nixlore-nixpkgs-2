From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wg-quick: use nftables if enabled
Date: Mon, 26 Dec 2022 11:12:59 +0000
Message-ID: <195945.c1365098266@nixpkgs.nixlore.dev>
In-Reply-To: <195945@nixpkgs.nixlore.dev>
References: <195945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195945#issuecomment-1365098266
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I think we should replace iptables at https://github.com/NixOS/nixpkgs/blob/366683965efdd171880c6c4bb15ba19a60ed9966/pkgs/tools/networking/wireguard-tools/default.nix#L42
