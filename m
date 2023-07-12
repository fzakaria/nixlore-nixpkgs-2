From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: add sri-hash to output
Date: Wed, 12 Jul 2023 10:04:20 +0000
Message-ID: <240939.c1632218806@nixpkgs.nixlore.dev>
In-Reply-To: <240939@nixpkgs.nixlore.dev>
References: <240939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240939#issuecomment-1632218806
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, SRI is just an alternative hash format, and it can be employed in any place a hash can: cargo hashes, fetchurl hashes, vendor hashes on go and nim packages etc.
