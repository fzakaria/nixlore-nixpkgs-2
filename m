From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draco: 1.5.0 -> 1.5.2
Date: Thu, 14 Apr 2022 11:10:07 +0000
Message-ID: <165346.c1099075770@nixpkgs.nixlore.dev>
In-Reply-To: <165346@nixpkgs.nixlore.dev>
References: <165346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165346#issuecomment-1099075770
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing a compiler / glibc update broke something.

Looks like upstream has released version 1.5.12 a while ago, might be worth a try to see if that builds ootb.

ping @lourkeur as you are listed as the maintainer for ghc_filesystem and presumably more familiar with that library than I am
