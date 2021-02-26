From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabridge, yabridgectl: 3.0.0 -> 3.0.1
Date: Fri, 26 Feb 2021 17:17:59 +0000
Message-ID: <114476.c786779609@nixpkgs.nixlore.dev>
In-Reply-To: <114476@nixpkgs.nixlore.dev>
References: <114476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114476#issuecomment-786779609
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114476` at aa3f1bf5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- yabridgectl <https://gist.github.com/082a45b65773ee03e3d8345472116e3f>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/audio/yabridgectl/default.nix:12:5:
```
   |
12 |     ./libyabridge-from-nix-profiles.patch
   |     ^
```
