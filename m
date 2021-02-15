From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 1.1.1 -> 1.2.1
Date: Mon, 15 Feb 2021 08:54:56 +0000
Message-ID: <113181.c779066532@nixpkgs.nixlore.dev>
In-Reply-To: <113181@nixpkgs.nixlore.dev>
References: <113181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113181#issuecomment-779066532
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113181` at 701a3249 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- newsflash <https://gist.github.com/ebcfe81249197e45c816da5c1380f52a>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/feedreaders/newsflash/default.nix:34:5:
```
   |
34 |     ./no-post-install.patch
   |     ^
```
