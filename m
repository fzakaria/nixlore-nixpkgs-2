From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Mon, 01 Mar 2021 20:23:52 +0000
Message-ID: <113932.r601132378@nixpkgs.nixlore.dev>
In-Reply-To: <113932@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#pullrequestreview-601132378
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* Would you mind rebasing on the latest master and force-pushing? It's a little strange that bumping `fish` would be a mass rebuild...
* Could you please squash the "official 3.2.0" commit into `fish: 3.1.2 -> 3.2.0`?
* Could we save the `fish: execute fish tests` for another PR, so we don't have to wait for the `get rid of the coreutils input` TODO to be addressed?

Thanks!
