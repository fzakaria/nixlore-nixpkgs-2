From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: move rpfilter to mangle.PREROUTING to fix conntrack
Date: Mon, 10 Jan 2022 16:30:05 +0000
Message-ID: <110197.c1009064879@nixpkgs.nixlore.dev>
In-Reply-To: <110197@nixpkgs.nixlore.dev>
References: <110197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110197#issuecomment-1009064879
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rp_filter is "default on" for better security

its just a warning in the console, similar to [option x was renamed](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/rename.nix)
