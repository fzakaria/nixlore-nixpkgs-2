From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-hyperion: fix build
Date: Sat, 10 Sep 2022 22:30:09 +0000
Message-ID: <190721.c1242814010@nixpkgs.nixlore.dev>
In-Reply-To: <190721@nixpkgs.nixlore.dev>
References: <190721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190721#issuecomment-1242814010
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj I could, but I would need to set it to master and not a specific version. Is that accepted in general? If yes, I can commit that. But even if I commit. How can I test it before merging?

Yes, set version to `unstable-YYYY-MM-DD` (commit date) and `rev` to commit hash.

Make it in a different PR. And reference this one as explanation.
