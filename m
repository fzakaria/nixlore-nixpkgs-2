From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake/lib.nixosSystem: add `_file`-keys for error-location if needed
Date: Fri, 17 Dec 2021 10:40:38 +0000
Message-ID: <129924.c996617241@nixpkgs.nixlore.dev>
In-Reply-To: <129924@nixpkgs.nixlore.dev>
References: <129924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129924#issuecomment-996617241
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't recall the details anymore, but I *think* this was a flake-specific issue. Can you reproduce the overall problem with a non-flake NixOS configuration? If that's the case, please share your code with me and if needed, we should move the change to `nixos/lib/eval-config.nix` indeed.
