From: "tim2CF" <tim2CF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs 20.09 release is gone
Date: Wed, 06 Jan 2021 08:38:52 +0000
Message-ID: <108568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108568
X-GitHub-Login: tim2CF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
evaluating file '/app/nix/nixpkgs20.nix'
downloading 'https://github.com/NixOS/nixpkgs/archive/20.09.tar.gz'...
error: while evaluating the attribute 'buildInputs' of the derivation 'coins-agent-shell' at /app/nix/shell.nix:21:3:
while evaluating 'getOutput' at /nix/store/ljscppi60hbm0g2b3y85g9dsq6jkfsya-source/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /nix/store/ljscppi60hbm0g2b3y85g9dsq6jkfsya-source/pkgs/stdenv/generic/make-derivation.nix:142:17, called from undefined position:
while evaluating the file '/app/nix/nixpkgs20.nix':
unable to download 'https://github.com/NixOS/nixpkgs/archive/20.09.tar.gz': HTTP error 404
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108568
