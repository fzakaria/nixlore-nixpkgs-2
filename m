From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmediathekview: 2019-01-06 -> 0.2.1
Date: Sat, 08 May 2021 12:09:41 +0000
Message-ID: <122185.c835331764@nixpkgs.nixlore.dev>
In-Reply-To: <122185@nixpkgs.nixlore.dev>
References: <122185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122185#issuecomment-835331764
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122185` at f603de34 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qmediathekview

  1 suggestion:

- warning: unused-argument

Unused argument: `qttools`.
Near pkgs/applications/video/qmediathekview/default.nix:10:3:
```
   |
10 | , qttools
   |   ^
```
