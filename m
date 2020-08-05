From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: 0.12.0 -> 0.12.1
Date: Wed, 05 Aug 2020 15:25:53 +0000
Message-ID: <94714.r461775097@nixpkgs.nixlore.dev>
In-Reply-To: <94714@nixpkgs.nixlore.dev>
References: <94714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94714#pullrequestreview-461775097
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64
- [x] executables tested on x86_64
- [ ] all depending packages build
   * `electron-cash` fails to build, probably not caused by this PR: https://hydra.nixos.org/job/nixpkgs/trunk/electron-cash.x86_64-linux

Reviewed-by: mmilata <mmilata@users.noreply.github.com>
