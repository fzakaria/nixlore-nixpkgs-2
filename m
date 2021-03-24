From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika-backup: 0.2.1 -> 0.2.2
Date: Wed, 24 Mar 2021 11:31:45 +0000
Message-ID: <117459.c805747957@nixpkgs.nixlore.dev>
In-Reply-To: <117459@nixpkgs.nixlore.dev>
References: <117459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117459#issuecomment-805747957
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117459` at 877dc284 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pika-backup

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/backup/pika-backup/default.nix:39:5:
```
   |
39 |     (substituteAll {
   |     ^
```
