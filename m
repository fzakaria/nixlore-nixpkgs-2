From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: require big-parallel on large, slow builds
Date: Tue, 08 Mar 2022 12:53:19 +0000
Message-ID: <120679.c1061746163@nixpkgs.nixlore.dev>
In-Reply-To: <120679@nixpkgs.nixlore.dev>
References: <120679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120679#issuecomment-1061746163
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6C12T (i7-8700K) with 32GB RAM.
6 minutes into the build earlyoom killed the build at 46%. Peak memory usage was apparently >20GB.

I disagree.
