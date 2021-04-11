From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcb2gcode: 2.3.0 -> 2.3.1
Date: Sun, 11 Apr 2021 17:00:48 +0000
Message-ID: <119136.c817338802@nixpkgs.nixlore.dev>
In-Reply-To: <119136@nixpkgs.nixlore.dev>
References: <119136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119136#issuecomment-817338802
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119136` at ef2b74c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pcb2gcode

  1 suggestion:

- warning: unused-argument

Unused argument: `bash`.
Near pkgs/tools/misc/pcb2gcode/default.nix:11:3:
```
   |
11 | , bash
   |   ^
```
