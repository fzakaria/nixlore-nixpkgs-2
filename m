From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb/mysql permission denied
Date: Mon, 24 Aug 2020 17:08:41 +0000
Message-ID: <96166.c679252855@nixpkgs.nixlore.dev>
In-Reply-To: <96166@nixpkgs.nixlore.dev>
References: <96166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96166#issuecomment-679252855
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kloenk what version of `mariadb` are you running? Can you please paste the actual error output from `journald`? See the [release notes](https://github.com/NixOS/nixpkgs/commit/806253800ba72152e9f12c9f2fd1e97a3ebecbe8#diff-43de86228df91216c5cfc9446cb041fe) because this may be the solution to your problem.
