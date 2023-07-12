From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 102.13.0 -> 115.0
Date: Wed, 12 Jul 2023 13:29:49 +0000
Message-ID: <242970.c1632534336@nixpkgs.nixlore.dev>
In-Reply-To: <242970@nixpkgs.nixlore.dev>
References: <242970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242970#issuecomment-1632534336
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires a backport to stable, but let's not just yet make 115 the default on stable.

FWIW: I think skipping the maintainer review and immediately going for the default version was not ideal, given our lack of experience with the new release.
