From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-22.11 - iteration 2 - 2022-12-19
Date: Wed, 21 Dec 2022 12:20:52 +0000
Message-ID: <206838.c1361246747@nixpkgs.nixlore.dev>
In-Reply-To: <206838@nixpkgs.nixlore.dev>
References: <206838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206838#issuecomment-1361246747
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/NixOS/nixpkgs/commit/2252245f9228f460542166450631d2bc6c534d0f was supposed to fix the error (`/nix/store/8z9x6zr808db6s2cisgfcxfglp8d88hq-stdenv-darwin/setup: line 97: otool: command not found` during installPhase), but didn't. cc @joshchngs
