From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianobar: use ffmpeg4
Date: Sun, 02 May 2021 10:22:29 +0000
Message-ID: <121486.c830785570@nixpkgs.nixlore.dev>
In-Reply-To: <121486@nixpkgs.nixlore.dev>
References: <121486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121486#issuecomment-830785570
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121486` at 885caf29 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pianobar

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/pianobar/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
