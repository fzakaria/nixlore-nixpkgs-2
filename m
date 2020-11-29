From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.buildRustCrate: Fix after hashing method change
Date: Sun, 29 Nov 2020 17:24:03 +0000
Message-ID: <105379.c735427406@nixpkgs.nixlore.dev>
In-Reply-To: <105379@nixpkgs.nixlore.dev>
References: <105379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105379#issuecomment-735427406
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only fixes the tests for x86_64-linux, every other platform is still broken.
