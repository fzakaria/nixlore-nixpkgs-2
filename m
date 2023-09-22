From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tests.nixpkgs-check-by-name on aarch64-linux
Date: Fri, 22 Sep 2023 21:58:55 +0000
Message-ID: <256773.c1732073797@nixpkgs.nixlore.dev>
In-Reply-To: <256773@nixpkgs.nixlore.dev>
References: <256773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256773#issuecomment-1732073797
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh it's not deterministic! I can reproduce this even on `x86_64-linux` if I try it a couple times.. Investigating
