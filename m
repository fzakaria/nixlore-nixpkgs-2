From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fakeroute`: upstream is 404 and even removed from The Wayback Machine
Date: Tue, 07 Dec 2021 04:34:15 +0000
Message-ID: <149201.c987560643@nixpkgs.nixlore.dev>
In-Reply-To: <149201@nixpkgs.nixlore.dev>
References: <149201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149201#issuecomment-987560643
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[fakeroute-0.3.tar.gz](https://github.com/NixOS/nixpkgs/files/7665500/fakeroute-0.3.tar.gz)

It's still in the Nix cache:
```
nix-repl> :b pkgs.fakeroute.src

this derivation produced the following outputs:
  out -> /nix/store/3myrijdl1nbj8xjnskdxdylif4rr3290-fakeroute-0.3.tar.gz
```
