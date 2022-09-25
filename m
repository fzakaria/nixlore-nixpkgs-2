From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pathspec: set pyproject format
Date: Sun, 25 Sep 2022 19:27:34 +0000
Message-ID: <190845.c1257262147@nixpkgs.nixlore.dev>
In-Reply-To: <190845@nixpkgs.nixlore.dev>
References: <190845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190845#issuecomment-1257262147
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi: In this case adding setuptools becomes necessary when you switch to pyproject format. I'd be okay to pick this into staging-next, given that it has some cleanup.

Please update the commit message and rebase as intended.
