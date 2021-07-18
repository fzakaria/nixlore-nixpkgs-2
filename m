From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skytemple-rust: fix for Darwin
Date: Sun, 18 Jul 2021 13:35:18 +0000
Message-ID: <130549.c882057547@nixpkgs.nixlore.dev>
In-Reply-To: <130549@nixpkgs.nixlore.dev>
References: <130549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130549#issuecomment-882057547
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130549` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python38Packages.skytemple-ssb-debugger
- python39Packages.skytemple-ssb-debugger
- skytemple

  4 packages failed to build:

- python38Packages.skytemple-dtef
- python38Packages.skytemple-files
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files

  2 packages built:

- python38Packages.skytemple-rust
- python39Packages.skytemple-rust

On M1 using Rosetta.
