From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rpiplay
Date: Thu, 29 Apr 2021 06:08:20 +0000
Message-ID: <121117.c828964620@nixpkgs.nixlore.dev>
In-Reply-To: <121117@nixpkgs.nixlore.dev>
References: <121117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121117#issuecomment-828964620
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121117` at 70c30643 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rpiplay

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/rpiplay/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
