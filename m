From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lima: 0.13.0 -> 0.14.2
Date: Thu, 05 Jan 2023 17:12:16 +0000
Message-ID: <206285.c1372495309@nixpkgs.nixlore.dev>
In-Reply-To: <206285@nixpkgs.nixlore.dev>
References: <206285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206285#issuecomment-1372495309
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My idea is to not try to fiddle too much with the apple sdk at the moment. As is, if the new apple sdks are added to nix, it may work automatically if I understand?

Yes. Bumping the apple sdk is hard work, however (see the monthly macOS roundup: https://discourse.nixos.org/t/nix-macos-monthly/12330), so don't expect that to happen anytime soon.
