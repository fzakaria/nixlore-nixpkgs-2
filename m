From: "jpgu-epam" <jpgu-epam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Uptade pytest-timeout and x265 derivations
Date: Thu, 10 Sep 2020 09:04:42 +0000
Message-ID: <97527.c690098490@nixpkgs.nixlore.dev>
In-Reply-To: <97527@nixpkgs.nixlore.dev>
References: <97527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97527#issuecomment-690098490
X-GitHub-Login: jpgu-epam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. nixos-20.03 is the wrong branch, even if this were a backport, it should be release-20.03
> 2. is this a backport? does `master` have this? if so, please backport with `git cherry-pick -x` as outlined [here](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#backporting-changes).

In master [PR ](https://github.com/NixOS/nixpkgs/pull/97344) they told me these changes won't be backported. So, just need to change the target branch?
