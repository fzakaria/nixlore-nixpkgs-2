From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcb2gcode: 2.2.3 -> 2.3.0
Date: Fri, 12 Mar 2021 14:36:09 +0000
Message-ID: <116033.c797528721@nixpkgs.nixlore.dev>
In-Reply-To: <116033@nixpkgs.nixlore.dev>
References: <116033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116033#issuecomment-797528721
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116033` at abe705e9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pcb2gcode <https://gist.github.com/28ef2125404473c3eaa054ec5cfec48b>

  1 suggestion:

- warning: unused-argument

Unused argument: `bash`.
Near pkgs/tools/misc/pcb2gcode/default.nix:11:3:
```
   |
11 | , bash
   |   ^
```
