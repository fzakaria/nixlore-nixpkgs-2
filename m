From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password doesn't work on Darwin / macOS
Date: Sun, 28 Jul 2024 04:40:06 +0000
Message-ID: <254944.c2254341217@nixpkgs.nixlore.dev>
In-Reply-To: <254944@nixpkgs.nixlore.dev>
References: <254944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254944#issuecomment-2254341217
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve been using 1Password on Darwin for quite a while. I use an [activation script][1] in my nix-darwin config to move it to `/Applications`. Is there Darwin package going to continue to be updated when it’s marked broken?

[1]: https://github.com/reckenrode/nixos-configs/blob/main/modules/by-name/1p/1password/darwin-module.nix
