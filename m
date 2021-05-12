From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-http-signature: 0.1.0 -> 0.2.0
Date: Wed, 12 May 2021 08:00:43 +0000
Message-ID: <122686.c839554339@nixpkgs.nixlore.dev>
In-Reply-To: <122686@nixpkgs.nixlore.dev>
References: <122686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122686#issuecomment-839554339
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122686` at 72f5a13c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.requests-http-signature
- python39Packages.requests-http-signature

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/requests-http-signature/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
--------

Result of `nixpkgs-review pr 122686` at 72f5a13c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.requests-http-signature
- python39Packages.requests-http-signature

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/requests-http-signature/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
