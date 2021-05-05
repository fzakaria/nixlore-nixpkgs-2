From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Recursive type deprecation
Date: Wed, 05 May 2021 01:29:24 +0000
Message-ID: <99132.c832357751@nixpkgs.nixlore.dev>
In-Reply-To: <99132@nixpkgs.nixlore.dev>
References: <99132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99132#issuecomment-832357751
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
["trace: warning: The type `types.string\' of option `services.disnix.profiles\' defined in `/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-7/nixos/modules/services/misc/disnix.nix\' is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types."
 "trace: warning: The type `types.string\' of option `services.prometheus.remoteRead.*.name\' defined in `/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-7/nixos/modules/services/monitoring/prometheus/default.nix\' is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types."
 "trace: warning: The type `types.string\' of option `services.prometheus.remoteWrite.*.name\' defined in `/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-7/nixos/modules/services/monitoring/prometheus/default.nix\' is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types."]%                                  
```

Nice, it's actually working!
