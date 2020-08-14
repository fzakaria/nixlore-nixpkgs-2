From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replacement: init at 0.4.4
Date: Fri, 14 Aug 2020 09:44:06 +0000
Message-ID: <95210.c673990644@nixpkgs.nixlore.dev>
In-Reply-To: <95210@nixpkgs.nixlore.dev>
References: <95210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95210#issuecomment-673990644
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @siriobalmelli You did not follow my requests. Please read the link I gave you to nix.dev, and please don't use `with python.pkgs` for such a broad scope.

My apologies, I messed that one up.

Force-pushed with a specific use of `python3Packages.` or `with python3Packages;` in each case.
