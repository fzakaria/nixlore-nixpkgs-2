From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Sun, 24 Oct 2021 20:14:46 +0000
Message-ID: <141959.c950387672@nixpkgs.nixlore.dev>
In-Reply-To: <141959@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#issuecomment-950387672
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created https://github.com/NixOS/nixpkgs/pull/142778 to face the impurity problem.

So we can come back to gitMinimal, this PR is still valid and feedback is welcome. I hope we can get the cross compiled gitMinimal fixed, since it is a mandatory dependency for Nix flakes.
