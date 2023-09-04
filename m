From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fixing import bug for built-in hooks
Date: Mon, 04 Sep 2023 15:41:20 +0000
Message-ID: <251418.c1705464186@nixpkgs.nixlore.dev>
In-Reply-To: <251418@nixpkgs.nixlore.dev>
References: <251418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251418#issuecomment-1705464186
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh you made a [very helpful comment](https://github.com/NixOS/nixpkgs/pull/235123#issuecomment-1571902346) on my previous attempt to address this issue, thanks for that.  Unfortunately I introduced problems with that PR.  It's a little more invasive, but I think this actually does trick while also preventing those problems.  Can I get your thoughts and/or review on it?
