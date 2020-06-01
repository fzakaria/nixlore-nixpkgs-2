From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs has (SRI?) hashes that the Nix version in use on travis-ci (2.0.4) can't handle
Date: Mon, 01 Jun 2020 12:58:07 +0000
Message-ID: <89275.c636846347@nixpkgs.nixlore.dev>
In-Reply-To: <89275@nixpkgs.nixlore.dev>
References: <89275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89275#issuecomment-636846347
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm aware of that. I mentioned this option to have a mid-term solution for the *current* problems. We should probably bump this minver more regularly in the future to minimize the amount of Nix-related eval-problems in `nixpkgs`.
