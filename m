From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat: add aspect-cli 5.5.4 derivation
Date: Sun, 27 Aug 2023 22:14:00 +0000
Message-ID: <251557.c1694774294@nixpkgs.nixlore.dev>
In-Reply-To: <251557@nixpkgs.nixlore.dev>
References: <251557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251557#issuecomment-1694774294
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
[nix-shell:~/.cache/nixpkgs-review/pr-251557-1]$ results/aspect-cli/bin/bazel --help
bash: results/aspect-cli/bin/bazel: cannot execute: required file not found

[nix-shell:~/.cache/nixpkgs-review/pr-251557-1]$ results/aspect-cli/bin/bazel help
bash: results/aspect-cli/bin/bazel: cannot execute: required file not found
```
