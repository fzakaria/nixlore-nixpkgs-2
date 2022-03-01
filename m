From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Tue, 01 Mar 2022 14:55:41 +0000
Message-ID: <157087.c1055530055@nixpkgs.nixlore.dev>
In-Reply-To: <157087@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#issuecomment-1055530055
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg eval fail:
```
anonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-5/pkgs/applications/graphics/hdrmerge/default.nix:1:1 
called without required argument 'pkgconfig', at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-5/lib/customisation.nix:69:16
```
