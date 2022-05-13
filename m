From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix weasyprint on darwin (x86_64 and aarch64)
Date: Fri, 13 May 2022 03:37:36 +0000
Message-ID: <160349.r971666739@nixpkgs.nixlore.dev>
In-Reply-To: <160349@nixpkgs.nixlore.dev>
References: <160349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160349#pullrequestreview-971666739
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can't speak for Darwin, but doesn't seem to cause any regression on GNU/Linux.  Please rebase on top of master and reword the first line of the commit message to something like `python3Packages.weasyprint: fix build on Darwin` for a better chance of being merged soon.

Reviewed-by: McSinyx <McSinyx@users.noreply.github.com>
