From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.fancontrol: fix test; clean up module
Date: Fri, 07 May 2021 18:31:38 +0000
Message-ID: <122074.r654755048@nixpkgs.nixlore.dev>
In-Reply-To: <122074@nixpkgs.nixlore.dev>
References: <122074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122074#pullrequestreview-654755048
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
[nix-shell:~/.cache/nixpkgs-review/pr-122074]$ nix-build ./nixpkgs/ -A nixosTests.fancontrol
/nix/store/j99i7i1by3bxv1nlhhd02ndgyc5k8v4y-vm-test-run-fancontrol
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
