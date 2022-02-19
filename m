From: "frekw" <frekw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Net-SSLeay: 1.88 -> 1.92
Date: Sat, 19 Feb 2022 08:40:33 +0000
Message-ID: <160228.c1045968869@nixpkgs.nixlore.dev>
In-Reply-To: <160228@nixpkgs.nixlore.dev>
References: <160228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160228#issuecomment-1045968869
X-GitHub-Login: frekw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

First off, apologies for using this as a support forum.

I just installed `nix`, `nix-darwin` and `home-manager` two days ago and immediately ran into this when trying to install git.

How do I obtain this patch locally? `nix-channel --update && home-manager switch` still gives me the libcrypto error.

My `nix-channel --list` looks as follows:

```nix-channel --list
darwin https://github.com/LnL7/nix-darwin/archive/master.tar.gz
home-manager https://github.com/nix-community/home-manager/archive/master.tar.gz
```

Thanks!
