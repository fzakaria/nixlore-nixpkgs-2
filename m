From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xviewer: 2.8.3 -> 3.0.2
Date: Sat, 14 Aug 2021 17:04:15 +0000
Message-ID: <133926.c898930838@nixpkgs.nixlore.dev>
In-Reply-To: <133926@nixpkgs.nixlore.dev>
References: <133926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133926#issuecomment-898930838
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133926` at e6e0adac run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cinnamon.xviewer

  1 suggestion:

- warning: unused-argument

Unused argument: `file`.
Near pkgs/desktops/cinnamon/xviewer/default.nix:6:3:
```
  |
6 | , file
  |   ^
```
