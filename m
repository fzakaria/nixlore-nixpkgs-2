From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 1.50.1->2.0.0
Date: Wed, 25 Oct 2023 12:15:49 +0000
Message-ID: <249574.c1779142475@nixpkgs.nixlore.dev>
In-Reply-To: <249574@nixpkgs.nixlore.dev>
References: <249574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249574#issuecomment-1779142475
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the package is broken on the current version, maybe the 23.05 release package should be marked as broken if we don't want to push a breaking change?

I mean breaking change is broadly better than leaving it broken, but also 23.11 will be here soon enough, so it's up to you

Could also just merge to master for now and let someone ask for a backport if they really want one


Also if someone can confirm that this PR still works, I'm otherwise fine to hit merge on it now. Thank you for the contribution!
