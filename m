From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt2tc: init at 2020-12-30
Date: Sun, 14 Mar 2021 07:15:40 +0000
Message-ID: <116287.c798849845@nixpkgs.nixlore.dev>
In-Reply-To: <116287@nixpkgs.nixlore.dev>
References: <116287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116287#issuecomment-798849845
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116287` at c51001ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gpt2tc <https://gist.github.com/38eadb2738c6b46f42ec3303217e4659>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/text/gpt2tc/default.nix:13:5:
```
   |
13 |     ./0001-add-python-shebang.patch
   |     ^
```
