From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_zoom-us:_5.5.7011.0206_=E2=86=92_5.5.7938.0228?=
Date: Thu, 04 Mar 2021 11:58:15 +0000
Message-ID: <115065.c790562066@nixpkgs.nixlore.dev>
In-Reply-To: <115065@nixpkgs.nixlore.dev>
References: <115065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115065#issuecomment-790562066
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115065` at c722c4fd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- zoom-us <https://gist.github.com/f7a2884c4352681293aa2f5a7ed21810>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/applications/networking/instant-messengers/zoom-us/default.nix:5:3:
```
  |
5 | , fetchFromGitHub
  |   ^
```
