From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bisq-desktop: BUG: Could not connect to running Tor: Error reply: Invalid key type
Date: Tue, 21 Sep 2021 11:18:50 +0000
Message-ID: <138786.c923883429@nixpkgs.nixlore.dev>
In-Reply-To: <138786@nixpkgs.nixlore.dev>
References: <138786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138786#issuecomment-923883429
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resolve it.

I delete `~/.local/share/Bisq/btc_mainnet/tor` directory.
