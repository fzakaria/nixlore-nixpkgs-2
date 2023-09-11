From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: migrate packages to by-name hierarchy
Date: Mon, 11 Sep 2023 21:37:03 +0000
Message-ID: <254417.c1714619010@nixpkgs.nixlore.dev>
In-Reply-To: <254417@nixpkgs.nixlore.dev>
References: <254417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254417#issuecomment-1714619010
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah so I will work on updating https://github.com/NixOS/nixpkgs/pull/211832 next, which is the automated mass migration. I wouldn't want people to have to do this manually to save on both reviewer and contributor time.

I think it's fine if you happen to clean up the code or update the versions anyways though. Since you did the work here already I guess it's fine, but others should definitely not be encouraged to do this manually until the automated migration is done (it doesn't work automatically for all packages) :slightly_smiling_face:
