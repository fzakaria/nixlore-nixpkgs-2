From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heisenbridge: 1.7.0 -> 1.7.1
Date: Wed, 24 Nov 2021 23:35:51 +0000
Message-ID: <147024.c978463548@nixpkgs.nixlore.dev>
In-Reply-To: <147024@nixpkgs.nixlore.dev>
References: <147024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147024#issuecomment-978463548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ajs124 hmm... I'm not able to reproduce with `nix-build -A heisenbridge`. How did you get that?

``nixpkgs-review pr 147024``

nixpkgs-review merges the PR into the current master branch which maybe broke something?

@ofborg build heisenbridge
