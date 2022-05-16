From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.skyfield: init at 1.42
Date: Mon, 16 May 2022 04:33:44 +0000
Message-ID: <161918.c1127211261@nixpkgs.nixlore.dev>
In-Reply-To: <161918@nixpkgs.nixlore.dev>
References: <161918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161918#issuecomment-1127211261
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping again?

Something about this PR still causes nixpkgs-review to OOM:
```
Out of memory: Killed process 193171 (nix-env) total-vm:7482916kB, anon-rss:7340292kB, file-rss:228kB, shmem-rss:0kB, UID:1000 pgtables:14532kB oom_score_adj:200
```
