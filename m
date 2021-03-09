From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika-backup: init at 0.2.1
Date: Tue, 09 Mar 2021 17:39:09 +0000
Message-ID: <115573.c794213704@nixpkgs.nixlore.dev>
In-Reply-To: <115573@nixpkgs.nixlore.dev>
References: <115573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115573#issuecomment-794213704
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115573` at 33af2e02 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pika-backup <https://gist.github.com/30c7c18c28298cb019263dc76dcd2b87>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/backup/pika-backup/default.nix:39:5:
```
   |
39 |     (substituteAll {
   |     ^
```
