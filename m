From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pqiv: use ffmpeg4
Date: Sun, 02 May 2021 09:32:35 +0000
Message-ID: <121480.c830779098@nixpkgs.nixlore.dev>
In-Reply-To: <121480@nixpkgs.nixlore.dev>
References: <121480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121480#issuecomment-830779098
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121480` at 52752135 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pqiv

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/pqiv/default.nix:25:5:
```
   |
25 |     maintainers = [];
   |     ^
```
