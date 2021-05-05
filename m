From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.8.30 -> 0.9.0
Date: Wed, 05 May 2021 21:48:12 +0000
Message-ID: <121850.r652801467@nixpkgs.nixlore.dev>
In-Reply-To: <121850@nixpkgs.nixlore.dev>
References: <121850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121850#pullrequestreview-652801467
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You beat me to it, looks good. My build just finish successfully.

As a side note, you can convert hashes to base32 using `nix hash`, but I just had a look and could not find anything on the default hash format to use in nixpkgs, so I guess it does not matter.

Feel free to add me as a maintainer, otherwise I will do that in a separate commit.

Reviewed-by: FlorianFranzen <FlorianFranzen@users.noreply.github.com>
