From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity: Enable clipboard support
Date: Fri, 16 Apr 2021 19:39:28 +0000
Message-ID: <119654.c821520068@nixpkgs.nixlore.dev>
In-Reply-To: <119654@nixpkgs.nixlore.dev>
References: <119654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119654#issuecomment-821520068
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119654` at fbffc54a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- profanity

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/instant-messengers/profanity/default.nix:34:5:
```
   |
34 |     ./patches/packages-osx.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 119654` at fbffc54a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- profanity
