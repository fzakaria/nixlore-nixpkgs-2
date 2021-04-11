From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS has issues with performace on btrfs filesystem.
Date: Sun, 11 Apr 2021 12:17:45 +0000
Message-ID: <119100.c817298202@nixpkgs.nixlore.dev>
In-Reply-To: <119100@nixpkgs.nixlore.dev>
References: <119100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119100#issuecomment-817298202
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa are these the files you are referencing?
```
me on X542URR in ~/.cache/nix
at 🕙17:45:50 ❯ ls
binary-cache-v6.sqlite
binary-cache-v6.sqlite-journal
eval-cache-v2
fetcher-cache-v1.sqlite
fetcher-cache-v1.sqlite-journal
flake-registry.json -> /nix/store/qi48i5dkbffrdxc15rhdz1x4mpm6q6n3-flake-registry.json
```
If that is the case I might try it in a VM.
