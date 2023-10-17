From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] garage_0_7: drop, garage_0_9: init at 0.9.0
Date: Tue, 17 Oct 2023 14:24:32 +0000
Message-ID: <260255.r1682516205@nixpkgs.nixlore.dev>
In-Reply-To: <260255@nixpkgs.nixlore.dev>
References: <260255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260255#pullrequestreview-1682516205
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I successfully upgraded my cluster to 0.9 last night using this branch.

Result of `nixpkgs-review pr 260255` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  1 package built:

- garage (garage_0_9 ,garage_0_9_0)

-----

Result of `nixpkgs-review pr 260255` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  1 package built:

- garage (garage_0_9 ,garage_0_9_0)

-----

Result of `nixpkgs-review pr 260255` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- garage (garage_0_9 ,garage_0_9_0)

-----

Result of `nixpkgs-review pr 260255` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- garage (garage_0_9 ,garage_0_9_0)

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
