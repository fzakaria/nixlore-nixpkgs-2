From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.11.0 -> 0.12.0
Date: Thu, 25 Feb 2021 08:56:57 +0000
Message-ID: <114329.c785732358@nixpkgs.nixlore.dev>
In-Reply-To: <114329@nixpkgs.nixlore.dev>
References: <114329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114329#issuecomment-785732358
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114329` at 67138249 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- restic <https://gist.github.com/c1241cb4ebd922ececabdf0679f19333>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/backup/restic/default.nix:16:5:
```
   |
16 |     ./0001-Skip-testing-restore-with-permission-failure.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 114329` at 67138249 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- restic <https://gist.github.com/ef9b7b310464d5a8953d9198bd98c081>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/backup/restic/default.nix:16:5:
```
   |
16 |     ./0001-Skip-testing-restore-with-permission-failure.patch
   |     ^
```
