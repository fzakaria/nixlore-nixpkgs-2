From: "MrFreezeex" <MrFreezeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge Get version_linux.json context canceled error
Date: Wed, 05 Jul 2023 23:41:17 +0000
Message-ID: <241787.c1622688791@nixpkgs.nixlore.dev>
In-Reply-To: <241787@nixpkgs.nixlore.dev>
References: <241787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241787#issuecomment-1622688791
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Is it the full error? I would expect "context" cancelled to be something upon a ctrl-c/some signal to close protonmail-bridge... How did you run it `nix-shell -p protonmail-bridge` and launch it in your shell?
