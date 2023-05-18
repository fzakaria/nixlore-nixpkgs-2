From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 23.03 -> 23.05
Date: Thu, 18 May 2023 18:02:39 +0000
Message-ID: <232621.c1553424376@nixpkgs.nixlore.dev>
In-Reply-To: <232621@nixpkgs.nixlore.dev>
References: <232621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232621#issuecomment-1553424376
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it should be finally fixed.

@happysalada: as the derivation now requires to have languages.toml from upstream, `nix-update` cannot be used, right? I can of course add a custom update script.
