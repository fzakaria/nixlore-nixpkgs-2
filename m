From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.go: build fails
Date: Mon, 19 Dec 2022 17:14:19 +0000
Message-ID: <196111.c1357983499@nixpkgs.nixlore.dev>
In-Reply-To: <196111@nixpkgs.nixlore.dev>
References: <196111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196111#issuecomment-1357983499
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like getting gccgo to work is probably a better investment, since it also gains us something for the glibc based go packages.
