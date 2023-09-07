From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Thu, 07 Sep 2023 15:39:47 +0000
Message-ID: <253876.c1710380365@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1710380365
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Apparently the CI just fails on draft PRs:~~
```
$ git -c protocol.version=2 fetch --no-tags --prune --progress --no-recurse-submodules --depth=1 origin +refs/pull/253876/merge:refs/remotes/pull/253876/merge
  Error: fatal: couldn't find remote ref refs/pull/253876/merge
  Error: The process '/usr/bin/git' failed with exit code 128
```
Edit: Nevermind
