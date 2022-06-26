From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbaseencode: 1.0.12 -> 1.0.14
Date: Sun, 26 Jun 2022 23:07:48 +0000
Message-ID: <179250.r1019488468@nixpkgs.nixlore.dev>
In-Reply-To: <179250@nixpkgs.nixlore.dev>
References: <179250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179250#pullrequestreview-1019488468
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 179250` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- libbaseencode
- libcotp
- otpclient

pkgconfig is indeed fixed:
```
prefix=/nix/store/10k26cih6n7wd9ijd15j1j59674g89y3-libbaseencode-1.0.14
exec_prefix=${prefix}
libdir=/nix/store/10k26cih6n7wd9ijd15j1j59674g89y3-libbaseencode-1.0.14/lib
includedir=/nix/store/10k26cih6n7wd9ijd15j1j59674g89y3-libbaseencode-1.0.14/include
```

Reviewed-by: viraptor <viraptor@users.noreply.github.com>
