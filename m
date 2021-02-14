From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Sun, 14 Feb 2021 23:41:16 +0000
Message-ID: <112764.c778861985@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-778861985
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I misunderstood. I thought you meant "the filename [of the derivation] has no effect on the hash [in the store path]", but you meant that the filename [the store path] has no effect on the hash [the sha256 hash].
