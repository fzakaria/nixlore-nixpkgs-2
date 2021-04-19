From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] oauth2_proxy: add patch for CVE-2021-21291
Date: Mon, 19 Apr 2021 21:03:12 +0000
Message-ID: <119899.c822783220@nixpkgs.nixlore.dev>
In-Reply-To: <119899@nixpkgs.nixlore.dev>
References: <119899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119899#issuecomment-822783220
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119899` at d266f7e9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- oauth2_proxy

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/oauth2_proxy/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 119899` at d266f7e9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- oauth2_proxy

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/oauth2_proxy/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
