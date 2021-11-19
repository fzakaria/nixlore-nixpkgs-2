From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.m3u8: bump and fix build on Hydra (x86_64-darwin)
Date: Fri, 19 Nov 2021 23:09:13 +0000
Message-ID: <146667.c974530589@nixpkgs.nixlore.dev>
In-Reply-To: <146667@nixpkgs.nixlore.dev>
References: <146667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146667#issuecomment-974530589
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Keep the "hydra fixes". Builds should not be assuming `/tmp` is usable - it's a recipe for trouble so best fixed anyway.

Make sense. Can we merge this them?
