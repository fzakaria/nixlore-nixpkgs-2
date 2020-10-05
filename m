From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsort: init at 1.01
Date: Mon, 05 Oct 2020 05:55:23 +0000
Message-ID: <99606.c703413580@nixpkgs.nixlore.dev>
In-Reply-To: <99606@nixpkgs.nixlore.dev>
References: <99606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99606#issuecomment-703413580
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some minor nitpicking:

- The commit message `xmlsort: init at 1.01` should probably have been `perlPackages.XMLFilterSort: init at 1.01`. I find it useful to be able to to parse the commit messages (for Perl modules) sometimes.

- There is no `meta` provided for this derivation.
