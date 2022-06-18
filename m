From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beat singularity-tools up to shape
Date: Sat, 18 Jun 2022 10:54:57 +0000
Message-ID: <177908.c1159443858@nixpkgs.nixlore.dev>
In-Reply-To: <177908@nixpkgs.nixlore.dev>
References: <177908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-1159443858
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would probably have more spare time after June 21.

To speed up the merging of #158486, I would prefer limiting the scope of this PR to:
1.  Support multiple sources and non-vendored source build while
2.  Not to break the previous functionality of `singularity`, `singularity.nix` and `singularity-tools`.

Further improvements can be done in successive PRs.
