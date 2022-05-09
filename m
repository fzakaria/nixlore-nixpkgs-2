From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release Schedule for 22.05
Date: Mon, 09 May 2022 10:10:29 +0000
Message-ID: <165792.c1120906371@nixpkgs.nixlore.dev>
In-Reply-To: <165792@nixpkgs.nixlore.dev>
References: <165792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165792#issuecomment-1120906371
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Branches affected: [...] `22.05`

Are we changing the name of the release branch?
This used to be the name of the tag, which is a footgun https://github.com/NixOS/release-wiki/pull/13:

> the tags have caused confusion and security
problems when user configurations accidentally reference
the tag instead of the release branch.

> Releases are never final.
