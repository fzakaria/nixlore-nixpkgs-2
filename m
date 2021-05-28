From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-sweep: 0.5.0 -> 0.6.2
Date: Fri, 28 May 2021 10:10:17 +0000
Message-ID: <124451.r671145952@nixpkgs.nixlore.dev>
In-Reply-To: <124451@nixpkgs.nixlore.dev>
References: <124451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124451#pullrequestreview-671145952
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124451#issuecomment-850309814)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-124451]$ ./results/cargo-sweep/bin/cargo-sweep -h
cargo-sweep 0.6.2
holmgr <viktor.holmgren@gmail.com>
A tool for cleaning unused build files created by Cargo
[...]       
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
