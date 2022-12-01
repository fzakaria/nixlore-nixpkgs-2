From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/base: install vim w/nix-syntax plugin
Date: Thu, 01 Dec 2022 08:23:42 +0000
Message-ID: <201380.c1333388032@nixpkgs.nixlore.dev>
In-Reply-To: <201380@nixpkgs.nixlore.dev>
References: <201380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201380#issuecomment-1333388032
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think the best thing to do is to upstream nix syntax highlighting to the vim tree.

See here https://github.com/LnL7/vim-nix/issues/47

I'm mostly waiting on some word from LnL7 if they would be alright letting someone take over maintenance of the syntax definitions.

Or maybe the definitions could be added to the community repos or the official repos even as point of contact for vim maintainers.
