From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: Improve nixosModules.notDetected error location reporting
Date: Tue, 15 Nov 2022 15:39:58 +0000
Message-ID: <194763.c1315492667@nixpkgs.nixlore.dev>
In-Reply-To: <194763@nixpkgs.nixlore.dev>
References: <194763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194763#issuecomment-1315492667
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a Nix bug. Paths are the best kind of module reference.
