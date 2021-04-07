From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us 5.5.7938.0228 -> 5.6.13632.0328
Date: Wed, 07 Apr 2021 09:15:48 +0000
Message-ID: <118717.c814752113@nixpkgs.nixlore.dev>
In-Reply-To: <118717@nixpkgs.nixlore.dev>
References: <118717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118717#issuecomment-814752113
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118717` at d9620068 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zoom-us

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/applications/networking/instant-messengers/zoom-us/default.nix:5:3:
```
  |
5 | , fetchFromGitHub
  |   ^
```
