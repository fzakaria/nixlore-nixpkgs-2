From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall: move rpfilter to mangle.PREROUTING to fix conntrack
Date: Thu, 06 Oct 2022 11:54:13 +0000
Message-ID: <110197.c1269894877@nixpkgs.nixlore.dev>
In-Reply-To: <110197@nixpkgs.nixlore.dev>
References: <110197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110197#issuecomment-1269894877
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a bot that runs https://github.com/nix-community/label-approved regularly and it removes approval labels [in some cases](https://github.com/nix-community/label-approved/blob/5842492714f254bd18101eabf6540918773cd4c7/src/label_approved/cli.py#L131), maybe we disable that behavior? /cc @Artturin
