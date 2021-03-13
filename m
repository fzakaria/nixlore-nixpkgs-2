From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 2.7.1 -> 2.8.0
Date: Sat, 13 Mar 2021 04:06:40 +0000
Message-ID: <116135.c797862366@nixpkgs.nixlore.dev>
In-Reply-To: <116135@nixpkgs.nixlore.dev>
References: <116135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116135#issuecomment-797862366
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116135` at 612a687d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- crow-translate <https://gist.github.com/4f32681d089af1e2a322eae0b138e0fc>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/crow-translate/default.nix:59:5:
```
   |
59 |     (substituteAll {
   |     ^
```
