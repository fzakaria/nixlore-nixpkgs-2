From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dictdDBs.wiktionary, dictdDBs.wordnet: make independent of CPython2
Date: Mon, 09 Jan 2023 19:56:32 +0000
Message-ID: <204099.c1376209388@nixpkgs.nixlore.dev>
In-Reply-To: <204099@nixpkgs.nixlore.dev>
References: <204099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204099#issuecomment-1376209388
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c sorry I did not see this PR and started #209929 .  What do you think is the correct approach: use pypy2 which might fail to evaluate at some future point or convert the actual script which means messing with the code?
