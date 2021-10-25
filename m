From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: add "decoder" argument for gerrit
Date: Mon, 25 Oct 2021 10:49:41 +0000
Message-ID: <133604.c950791071@nixpkgs.nixlore.dev>
In-Reply-To: <133604@nixpkgs.nixlore.dev>
References: <133604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133604#issuecomment-950791071
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added a test for it, it can be run like so `nix build ".#fetchpatch.tests.decoder"`
