From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/remove-old-aliases.py: script to remove aliases older than $date
Date: Wed, 23 Feb 2022 09:28:27 +0000
Message-ID: <152162.r890809693@nixpkgs.nixlore.dev>
In-Reply-To: <152162@nixpkgs.nixlore.dev>
References: <152162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152162#pullrequestreview-890809693
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
- Works OK, tested with `maintainers/scripts/remove-old-aliases.py --year 2019 --month 6 --file ./pkgs/top-level/aliases.nix`

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
