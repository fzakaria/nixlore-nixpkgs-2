From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytfzf: init at 1.0.0
Date: Sun, 07 Mar 2021 16:41:22 +0000
Message-ID: <115340.c792307944@nixpkgs.nixlore.dev>
In-Reply-To: <115340@nixpkgs.nixlore.dev>
References: <115340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115340#issuecomment-792307944
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115340` at 49538473 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ytfzf <https://gist.github.com/a8398b4527f510ddfacb54a787d27159>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/ytfzf/default.nix:21:5:
```
   |
21 |     (substituteAll {
   |     ^
```
