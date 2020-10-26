From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bug: fix libnvidia-container build
Date: Mon, 26 Oct 2020 17:31:37 +0000
Message-ID: <101665.c716707946@nixpkgs.nixlore.dev>
In-Reply-To: <101665@nixpkgs.nixlore.dev>
References: <101665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101665#issuecomment-716707946
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @GuillaumeDesforges Nothing thorough. I ran all the binaries without arguments to make sure that works.
> 
> What derivation did you build ?

I ran `nix build -f. nvidia-docker` from a `nixpkgs` clone.
