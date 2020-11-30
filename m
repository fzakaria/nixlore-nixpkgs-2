From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: Add an updateScript
Date: Mon, 30 Nov 2020 11:01:34 +0000
Message-ID: <105166.c735715526@nixpkgs.nixlore.dev>
In-Reply-To: <105166@nixpkgs.nixlore.dev>
References: <105166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105166#issuecomment-735715526
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the updater script!

do you think it's possible to keep the sha256 hashes and modify the script to use the output of `nix-prefetch-url` as new hash instead?
