From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Mon, 16 Jan 2023 11:51:32 +0000
Message-ID: <209870.c1383936080@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1383936080
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build tests.stdenv.gcc-stageCompare-onRelevantPlatforms

- [x] [results on `x86_64-linux`](https://github.com/NixOS/nixpkgs/pull/209870/checks?check_run_id=10673113185)
- [x] [results on `aarch64-linux`](https://github.com/NixOS/nixpkgs/pull/209870/checks?check_run_id=10673472227)
