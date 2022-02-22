From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see iptables masquerade rule set by systemd since 21.11
Date: Tue, 22 Feb 2022 22:19:23 +0000
Message-ID: <156041.c1048266781@nixpkgs.nixlore.dev>
In-Reply-To: <156041@nixpkgs.nixlore.dev>
References: <156041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156041#issuecomment-1048266781
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I improved the docs in https://github.com/NixOS/nixpkgs/pull/161426, PTAL.

Fixing the nftables module, and using less iptables in the firewall module should probably be left to another PR.
