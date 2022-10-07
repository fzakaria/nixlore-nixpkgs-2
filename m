From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hy: 1.0a4 -> 0.24.0
Date: Fri, 07 Oct 2022 19:46:00 +0000
Message-ID: <194558.c1272031644@nixpkgs.nixlore.dev>
In-Reply-To: <194558@nixpkgs.nixlore.dev>
References: <194558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194558#issuecomment-1272031644
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, it's in the environment, but not available using `nix run` when using packages with `hy` as a dependency. Is there any way to fix that?

Not that I know and also it is not why `withPackages` exist.
