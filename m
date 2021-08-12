From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.12.1 -> 0.13.1
Date: Thu, 12 Aug 2021 07:19:52 +0000
Message-ID: <133559.c897407990@nixpkgs.nixlore.dev>
In-Reply-To: <133559@nixpkgs.nixlore.dev>
References: <133559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133559#issuecomment-897407990
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133559` at abf286ec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- phosh

  1 suggestion:

- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/applications/window-managers/phosh/default.nix:29:3:
```
   |
29 | , writeText
   |   ^
```
--------

Result of `nixpkgs-review pr 133559` at abf286ec run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- phosh
