From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] team-for-linux: 1.3.2 -> 1.3.8
Date: Wed, 06 Sep 2023 19:53:26 +0000
Message-ID: <251137.c1709009006@nixpkgs.nixlore.dev>
In-Reply-To: <251137@nixpkgs.nixlore.dev>
References: <251137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251137#issuecomment-1709009006
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> testing this doesn't resolve [#249081 (comment)](https://github.com/NixOS/nixpkgs/pull/249081#issuecomment-1707732925). I'm not sure if this is a widespread problem but it breaks teams entirely on my installation.

I _think_ it should merge cleanly with this, if you want to make a separate PR that modifies `electron` to `electron_24` in `pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix` in the mean time

Thank you for bring up that issue!
