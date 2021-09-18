From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: restore OpenCL support.
Date: Sat, 18 Sep 2021 22:14:53 +0000
Message-ID: <136402.c922381238@nixpkgs.nixlore.dev>
In-Reply-To: <136402@nixpkgs.nixlore.dev>
References: <136402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136402#issuecomment-922381238
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's ignore CI then `¯\_(ツ)_/¯` (previous results were fine; apart from timeouts).

I already ran the build and Sway test locally anyway:
```console
$ nix-build -A nixosTests.sway
/nix/store/i6c1ybq9jlbha0h6dzzac83agm4vdcwq-vm-test-run-sway
```
