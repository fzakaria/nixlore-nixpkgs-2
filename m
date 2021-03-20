From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 2.8.0 -> 2.8.1
Date: Sat, 20 Mar 2021 05:14:58 +0000
Message-ID: <117009.c803251522@nixpkgs.nixlore.dev>
In-Reply-To: <117009@nixpkgs.nixlore.dev>
References: <117009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117009#issuecomment-803251522
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117009` at 20d0a01f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- crow-translate <https://gist.github.com/240f9c928a86328629268e36a4236ba1>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/misc/crow-translate/default.nix:59:5:
```
   |
59 |     (substituteAll {
   |     ^
```
