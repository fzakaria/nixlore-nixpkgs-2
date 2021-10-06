From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Wed, 06 Oct 2021 18:54:30 +0000
Message-ID: <140627.c936902805@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#issuecomment-936902805
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jnetod proposed:
As upstream (MyPy) is still deciding on solution. For us, a solution for now could be to use a commit from 2021-09-17 (c6e8a0b74c32b99a863153dae55c3ba403a148b5) and apply the patch proposed by @AWhetter (which works for us). When upstream decides on a solution, a release will happen and the patch can be removed and version is usual again.
Seems doable. Thoughts? @nbraud @SuperSandro2000
