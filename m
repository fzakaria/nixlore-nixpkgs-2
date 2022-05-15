From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: 0.7.6 -> 0.8.0
Date: Sun, 15 May 2022 16:38:55 +0000
Message-ID: <171465.c1126975732@nixpkgs.nixlore.dev>
In-Reply-To: <171465@nixpkgs.nixlore.dev>
References: <171465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171465#issuecomment-1126975732
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg says on x86_64-darwin:

```
running install tests
/nix/store/1wdm5q2jjv7pr0g1czba84g9n6yz2pcr-stdenv-darwin/setup: line 1363: 14481 Killed: 9               $out/bin/boundary --help
builder for '/nix/store/glbds7mhd04hpwgzaqnra48v17rb6f1y-boundary-0.7.6.drv' failed with exit code 137
error: build of '/nix/store/glbds7mhd04hpwgzaqnra48v17rb6f1y-boundary-0.7.6.drv' failed
```

Not a regression though.
