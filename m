From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] hugo: 0.85.0 -> 0.86.0
Date: Mon, 26 Jul 2021 07:16:20 +0000
Message-ID: <131322.c886442695@nixpkgs.nixlore.dev>
In-Reply-To: <131322@nixpkgs.nixlore.dev>
References: <131322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131322#issuecomment-886442695
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somebody with more `hugo` knowledge should check whether https://github.com/gohugoio/hugo/releases/tag/v0.86.0 contains actual breaking changes IMHO. Being on stable doesn't mean that I don't want to receive bugfixes though.

If they follow semantic versioning then there should not have any bc break. I upgraded my site on netlify and everything works perfectly, just like all the updates.
