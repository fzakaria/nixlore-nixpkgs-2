From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zonemaster-cli: init at 4.0.1
Date: Fri, 19 Aug 2022 09:48:40 +0000
Message-ID: <187052.r1078562904@nixpkgs.nixlore.dev>
In-Reply-To: <187052@nixpkgs.nixlore.dev>
References: <187052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187052#pullrequestreview-1078562904
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Getting there! But doesn't seem to build according to `nix-shell -p nixpkgs-review --run "nix-review pr 187052"` which gives `error: undefined variable 'libintlperl'`

Also see some minor nitpicks inline
