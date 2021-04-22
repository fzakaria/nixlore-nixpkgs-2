From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mympd: 6.10.0 -> 7.0.2
Date: Thu, 22 Apr 2021 22:14:02 +0000
Message-ID: <120273.c825217766@nixpkgs.nixlore.dev>
In-Reply-To: <120273@nixpkgs.nixlore.dev>
References: <120273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120273#issuecomment-825217766
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120273` at 379a37ff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mympd

  1 suggestion:

- warning: unused-argument

Unused argument: `mongoose`.
Near pkgs/applications/audio/mympd/default.nix:11:3:
```
   |
11 | , mongoose
   |   ^
```
--------

Result of `nixpkgs-review pr 120273` at 379a37ff run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mympd
