From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-chromecast: 0.2.6 -> 0.2.7
Date: Tue, 19 Jan 2021 08:03:57 +0000
Message-ID: <109840.r570984594@nixpkgs.nixlore.dev>
In-Reply-To: <109840@nixpkgs.nixlore.dev>
References: <109840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109840#pullrequestreview-570984594
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/109840#issuecomment-762671062)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-109840]$ ./results/go-chromecast/bin/go-chromecast -h
Control your Google Chromecast or Google Home Mini from the
command line.

Usage:
  go-chromecast [flags]
  go-chromecast [command]
[...]
```

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
