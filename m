From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.mousepad: 0.5.3 -> 0.5.4
Date: Mon, 05 Apr 2021 15:48:53 +0000
Message-ID: <118601.c813464998@nixpkgs.nixlore.dev>
In-Reply-To: <118601@nixpkgs.nixlore.dev>
References: <118601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118601#issuecomment-813464998
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118601` at 4a236044 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xfce.mousepad

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
--------

Result of `nixpkgs-review pr 118601` at 4a236044 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xfce.mousepad
