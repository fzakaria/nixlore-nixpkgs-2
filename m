From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustscan: fix build on darwin, set meta.platforms for maintainer Supersandro2000
Date: Mon, 26 Oct 2020 10:27:22 +0000
Message-ID: <101745.c716455709@nixpkgs.nixlore.dev>
In-Reply-To: <101745@nixpkgs.nixlore.dev>
References: <101745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101745#issuecomment-716455709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most of these look to be go or rust and inherit their platforms from the respective builder, setting meta.platforms is redundant.

I want a linter for such stuff which tells me yay or nay...

@zowoq Can you take another look please?
