From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Thu, 28 Apr 2022 23:20:54 +0000
Message-ID: <148618.c1112740602@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-1112740602
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe you are building for a different target platform? I've only tested `aarch64-multiplatform` so far

That's the target platform I was building for.  Very strange.

Can I ask what master/staging commit you cherry-picked this on top of before building?  If the issue was resolved somewhere and I just haven't pulled the fix yet, I'll close #170826.
