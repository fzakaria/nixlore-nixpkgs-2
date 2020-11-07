From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.brotli: fix patch
Date: Sat, 07 Nov 2020 19:09:03 +0000
Message-ID: <102967.r525674255@nixpkgs.nixlore.dev>
In-Reply-To: <102967@nixpkgs.nixlore.dev>
References: <102967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102967#pullrequestreview-525674255
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:~/.cache/nixpkgs-review/pr-102967]$ nix-build ./nixpkgs/ -A pkgsStatic.brotli
/nix/store/6d80j40adjzdw0qz250kkai0z5dvxpji-brotli-1.0.9-x86_64-unknown-linux-musl
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
