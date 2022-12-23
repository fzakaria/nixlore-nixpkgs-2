From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Show more info in the generation chooser
Date: Fri, 23 Dec 2022 00:50:10 +0000
Message-ID: <156752.c1363477856@nixpkgs.nixlore.dev>
In-Reply-To: <156752@nixpkgs.nixlore.dev>
References: <156752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156752#issuecomment-1363477856
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The distro name option is actually being implemented in another PR: https://github.com/NixOS/nixpkgs/pull/206655
My other comments still stand though, esp. modularity that could be allowed with a custom format-string like option. Again, feel free to consider this out of scope as this might require work on other bootloader generators though.
