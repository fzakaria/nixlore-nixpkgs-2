From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Thu, 18 Jul 2024 06:08:55 +0000
Message-ID: <255937.c2235699154@nixpkgs.nixlore.dev>
In-Reply-To: <255937@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#issuecomment-2235699154
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, it didn't fail when I made the commit, but it does now.

I tried adding a patch using `fetchpatch` but got some parsing error. I don't want to add the patch to the repo itself so I've disabled the test with the PR in a comment.
