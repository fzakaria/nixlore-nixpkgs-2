From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-timeout: 1.3.3 -> 1.4.2
Date: Fri, 11 Sep 2020 01:21:33 +0000
Message-ID: <97621.c690816758@nixpkgs.nixlore.dev>
In-Reply-To: <97621@nixpkgs.nixlore.dev>
References: <97621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97621#issuecomment-690816758
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get the same error, but my dask derivation must be different than yours: ``/nix/store/g9hz518vyk4qgsgdfb8y240fz5v82fjs-python3.8-dask-2.22.0``
``nix-review -p python38Packages.dask`` result:
```
https://github.com/NixOS/nixpkgs/pull/97621
1 package built:
python38Packages.dask
```
