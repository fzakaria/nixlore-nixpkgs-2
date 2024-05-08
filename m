From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-gc: add `perUser` option
Date: Wed, 08 May 2024 05:50:10 +0000
Message-ID: <260620.c2099790635@nixpkgs.nixlore.dev>
In-Reply-To: <260620@nixpkgs.nixlore.dev>
References: <260620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260620#issuecomment-2099790635
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lingering should be solved now, after #3702

His comment was made after that PR merged. What he said was that a user has to know about the `linger` option and enable it if they want gc to run when logged out.

But I don't see any other viable alternative that doesn't convolute the options further, and no alternatives were raised anyway.
