From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 98: binutils-2.31.1: 5 advisories [6.1]
Date: Sun, 07 Feb 2021 21:53:49 +0000
Message-ID: <109147.c774774742@nixpkgs.nixlore.dev>
In-Reply-To: <109147@nixpkgs.nixlore.dev>
References: <109147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109147#issuecomment-774774742
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think so. Best thing might be to bump to 2.32 and _hope_ that doesn't run into all the issues we had bumping to `2.34`. 

If that fails, we ought to try applying the patches manually to 2.31.
