From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cozy: 1.0.3 -> 1.1.2
Date: Sun, 29 Aug 2021 12:33:33 +0000
Message-ID: <136097.c907784348@nixpkgs.nixlore.dev>
In-Reply-To: <136097@nixpkgs.nixlore.dev>
References: <136097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136097#issuecomment-907784348
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136097` at ce79d5d9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cozy

  1 suggestion:

- warning: unused-argument

Unused argument: `file`.
Near pkgs/applications/audio/cozy-audiobooks/default.nix:14:3:
```
   |
14 | , file
   |   ^
```
--------

Result of `nixpkgs-review pr 136097` at ce79d5d9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cozy

  1 suggestion:

- warning: unused-argument

Unused argument: `file`.
Near pkgs/applications/audio/cozy-audiobooks/default.nix:14:3:
```
   |
14 | , file
   |   ^
```
