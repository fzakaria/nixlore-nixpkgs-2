From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dask*: various improvements
Date: Fri, 07 May 2021 05:43:42 +0000
Message-ID: <120318.r654097423@nixpkgs.nixlore.dev>
In-Reply-To: <120318@nixpkgs.nixlore.dev>
References: <120318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120318#pullrequestreview-654097423
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This built successfully on my mac:
```
$ nix-build -A python3Packages.dask-ml
/nix/store/sllszglfvy4r325y5r6786j29vw5i93g-python3.8-dask-ml-1.8.0
```

Reviewed-by: nbren12 <nbren12@users.noreply.github.com>
