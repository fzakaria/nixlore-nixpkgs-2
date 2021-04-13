From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Merge staging-next into staging
Date: Tue, 13 Apr 2021 11:37:19 +0000
Message-ID: <119255.c818667140@nixpkgs.nixlore.dev>
In-Reply-To: <119255@nixpkgs.nixlore.dev>
References: <119255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119255#issuecomment-818667140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about some of the conflicts, say `fetchpypi` vs. `fetchFromGitHub` (a few cases), but none of them seems important.

They are important because pypi often has no tests.
