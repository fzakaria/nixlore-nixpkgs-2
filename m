From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Thu, 15 Dec 2022 07:42:33 +0000
Message-ID: <203997.c1352671961@nixpkgs.nixlore.dev>
In-Reply-To: <203997@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#issuecomment-1352671961
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think subunit was just fixed: https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/subunit.aarch64-darwin

https://github.com/NixOS/nixpkgs/pull/201890

Still not sure why the depending builds seemed to be ok but the dependency seemingly not?
