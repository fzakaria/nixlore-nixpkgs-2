From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdfstudio change java
Date: Fri, 21 Jan 2022 01:30:59 +0000
Message-ID: <155938.c1018080219@nixpkgs.nixlore.dev>
In-Reply-To: <155938@nixpkgs.nixlore.dev>
References: <155938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155938#issuecomment-1018080219
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this derivation and pdfstudioviewer's are pretty much the same, you could build them with a generic builder. Much like yuzu does, although that seems a bit out of scope for this PR.

I agree, and this is the plan. But I need a bit more time to do that, so for now, i'd like to just unify the two packages, and then do another pull request later.
