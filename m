From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Tue, 13 Apr 2021 12:59:00 +0000
Message-ID: <106492.c818715224@nixpkgs.nixlore.dev>
In-Reply-To: <106492@nixpkgs.nixlore.dev>
References: <106492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492#issuecomment-818715224
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I took the pkg part out here: #119319 (also bumped to v3.1.0)
>
> Now let me look at all the suggestions for the module. I'm not very familiar with best practices for modules etc, though. So I might end up accepting most changes..

If you want to continue this you should really look at https://github.com/NixOS/nixpkgs/pull/119110 and https://github.com/NixOS/nixpkgs/pull/119262.

And note to @Izorkin and me: We should add @stevenroose as a co-author (author is not recommended AFAIK). so `Co-authored-by: Steven Roose <steven@stevenroose.org>` in the third line of the commit message
