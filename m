From: "thanasisn" <thanasisn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.arrow
Date: Sun, 02 Jul 2023 03:50:24 +0000
Message-ID: <241026.c1616341443@nixpkgs.nixlore.dev>
In-Reply-To: <241026@nixpkgs.nixlore.dev>
References: <241026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241026#issuecomment-1616341443
X-GitHub-Login: thanasisn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same problem is also with 
```
nix-shell -p rPackages.arrow
```
and
```
nix-env -iA nixos.rPackages.arrow
```
