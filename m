From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whois: 0.9.7 -> 0.9.13
Date: Thu, 22 Apr 2021 14:11:37 +0000
Message-ID: <120215.c824877145@nixpkgs.nixlore.dev>
In-Reply-To: <120215@nixpkgs.nixlore.dev>
References: <120215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120215#issuecomment-824877145
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120215` at 45a02c0c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- dnstwist
- python38Packages.whois
- python39Packages.whois

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/whois/default.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
--------

Result of `nixpkgs-review pr 120215` at 45a02c0c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- dnstwist
- python38Packages.whois
- python39Packages.whois

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/whois/default.nix:4:3:
```
  |
4 | , pytestCheckHook
  |   ^
```
