From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-clipman-plugin: 1.6.1 -> 1.6.2
Date: Tue, 04 May 2021 17:49:34 +0000
Message-ID: <121721.c832127420@nixpkgs.nixlore.dev>
In-Reply-To: <121721@nixpkgs.nixlore.dev>
References: <121721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121721#issuecomment-832127420
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121721` at 42a024f1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xfce.xfce4-clipman-plugin (xfce.xfce4_clipman_plugin)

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

Result of `nixpkgs-review pr 121721` at 42a024f1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xfce.xfce4-clipman-plugin (xfce.xfce4_clipman_plugin)
