From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts: update convert script patch to work with current mpv
Date: Thu, 22 Apr 2021 18:15:47 +0000
Message-ID: <120246.c825077661@nixpkgs.nixlore.dev>
In-Reply-To: <120246@nixpkgs.nixlore.dev>
References: <120246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120246#issuecomment-825077661
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120246` at 72cc4057 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mpvScripts.convert

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/mpv/scripts/convert.nix:13:15:
```
   |
13 |   patches = [ ./convert.patch ];
   |               ^
```
