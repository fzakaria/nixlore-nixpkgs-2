From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity 0.10.0 -> 0.11.0
Date: Sun, 18 Jul 2021 16:07:06 +0000
Message-ID: <130559.c882079897@nixpkgs.nixlore.dev>
In-Reply-To: <130559@nixpkgs.nixlore.dev>
References: <130559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130559#issuecomment-882079897
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130559` at 9d86dc11 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- profanity

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/networking/instant-messengers/profanity/default.nix:34:5:
```
   |
34 |     ./patches/packages-osx.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 130559` at 9d86dc11 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- profanity
