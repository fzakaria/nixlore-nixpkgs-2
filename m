From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mya: init at 1.0.0
Date: Fri, 04 Aug 2023 06:29:04 +0000
Message-ID: <240405.c1665080704@nixpkgs.nixlore.dev>
In-Reply-To: <240405@nixpkgs.nixlore.dev>
References: <240405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240405#issuecomment-1665080704
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing! I pushed your patch, co-authoring you. Unable to build on darwin myself i'll refrain from pushing the fix upstream.

> (I wonder if we should call this mya instead, to match the binary and AUR package name?)

That was my original pname, but then I assumed the repo name was canon, never checking repology. I switched the pname to `mya`.

@ofborg build mya
