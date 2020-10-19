From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update unstable version naming conventions
Date: Mon, 19 Oct 2020 10:21:04 +0000
Message-ID: <100833.c711993364@nixpkgs.nixlore.dev>
In-Reply-To: <100833@nixpkgs.nixlore.dev>
References: <100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100833#issuecomment-711993364
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of bikeshedding, but here's a rewording I find easier to follow:

> If a package is not a release but a commit from a repository, then the version part of the name *must* be the date of that (fetched) commit in `"YYYY-MM-DD"` format, followed by `"-unstable"` — e.g., `"pkgname-2014-09-23-unstable"`.
