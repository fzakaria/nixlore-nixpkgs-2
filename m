From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Tue, 24 Nov 2020 21:15:03 +0000
Message-ID: <103501.c733237512@nixpkgs.nixlore.dev>
In-Reply-To: <103501@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#issuecomment-733237512
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wiki: https://nixos.wiki/wiki/Development_environment_with_nix-shell
> wiki / cachix: https://nixos.wiki/wiki/Caching_nix_shell_build_inputs

BTW I just updated those to use `nativeBuildInputs` where appropriate. Perhaps is a hoop users won't choose to jump through, and that's fine, but at least those docs won't be misleading them.
