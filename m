From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 6.3.0 -> 6.4.0
Date: Sat, 13 Nov 2021 23:25:28 +0000
Message-ID: <145762.c968174302@nixpkgs.nixlore.dev>
In-Reply-To: <145762@nixpkgs.nixlore.dev>
References: <145762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145762#issuecomment-968174302
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145762` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- octave-jit

  1 package failed to build:

- librsb

  4 packages built:

- gama
- minc_widgets
- octave
- octaveFull

`librsb` is broken on `master` too.

Build log: http://ix.io/3EUS
