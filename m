From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild / can't activate new config, bootctl fails due to buggy EFI.
Date: Mon, 22 Jul 2024 15:25:15 +0000
Message-ID: <221246.c2243232687@nixpkgs.nixlore.dev>
In-Reply-To: <221246@nixpkgs.nixlore.dev>
References: <221246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221246#issuecomment-2243232687
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue on x86_64 when I `nixos-rebuild switch` after resuming from hibernation. It works OK if I reboot first.
