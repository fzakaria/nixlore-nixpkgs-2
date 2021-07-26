From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] hugo: 0.85.0 -> 0.86.0
Date: Mon, 26 Jul 2021 07:11:03 +0000
Message-ID: <131322.c886438807@nixpkgs.nixlore.dev>
In-Reply-To: <131322@nixpkgs.nixlore.dev>
References: <131322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131322#issuecomment-886438807
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody with more `hugo` knowledge should check whether https://github.com/gohugoio/hugo/releases/tag/v0.86.0 contains actual breaking changes IMHO. Being on stable doesn't mean that I don't want to receive bugfixes though.

I don't remember that there were some serious attempts to be as strict as e.g. RHEL in regards to a backporting policy. If we want such a policy-change, this should be discussed with the entire community (e.g. in Discourse or in an RFC). Until now I can only remember that this came up in some "niche-threads" like this one and I doubt that this will change anything.
