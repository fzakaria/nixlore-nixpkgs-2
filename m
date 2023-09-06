From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack2: fix build on Darwin
Date: Wed, 06 Sep 2023 23:01:31 +0000
Message-ID: <253726.c1709234988@nixpkgs.nixlore.dev>
In-Reply-To: <253726@nixpkgs.nixlore.dev>
References: <253726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253726#issuecomment-1709234988
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 253726` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- aj-snapshot
- faust2jack
- faust2jaqt
- giada

  1 package failed to build:

- koboredux

  6 packages built:

- audiality2
- jack2
- jack2.dev
- koboredux-free
- ltc-tools
- soundtracker
