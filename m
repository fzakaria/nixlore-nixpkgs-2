From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] songrec: init at 0.1.8
Date: Tue, 01 Jun 2021 17:48:54 +0000
Message-ID: <125243.c852326165@nixpkgs.nixlore.dev>
In-Reply-To: <125243@nixpkgs.nixlore.dev>
References: <125243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125243#issuecomment-852326165
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125243` at 47da9808 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- songrec

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/audio/songrec/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
