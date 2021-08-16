From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector: 0.26.0 -> 0.31.0
Date: Mon, 16 Aug 2021 09:18:14 +0000
Message-ID: <134240.c899358234@nixpkgs.nixlore.dev>
In-Reply-To: <134240@nixpkgs.nixlore.dev>
References: <134240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134240#issuecomment-899358234
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134240` at 4e2ec502 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- opentelemetry-collector

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/misc/opentelemetry-collector/default.nix:3:3:
```
  |
3 | , stdenv
  |   ^
```
--------

Result of `nixpkgs-review pr 134240` at 4e2ec502 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- opentelemetry-collector

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/misc/opentelemetry-collector/default.nix:3:3:
```
  |
3 | , stdenv
  |   ^
```
