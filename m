From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flamenco, flamenco: init at 3.5
Date: Tue, 23 Apr 2024 10:46:18 +0000
Message-ID: <260812.c2071984656@nixpkgs.nixlore.dev>
In-Reply-To: <260812@nixpkgs.nixlore.dev>
References: <260812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260812#issuecomment-2071984656
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead I added `../../../../` to the nixos modules config, which corresponds to the package's path in the nix store
This is actually a pretty neat workaround and not nearly as hacky as my patch :-D

I looked through your module and it looks pretty solid! Will probably test it in the future. I'd love to see this one being merged!
