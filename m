From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Mon, 23 Aug 2021 10:22:01 +0000
Message-ID: <133431.c903638768@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#issuecomment-903638768
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @lovesegfault I can build on this branch `pkgs.hello` now, but some of the changes are slightly messy. So before I continue here, I'd have two requests:

* It would be nice to get some feedback to the current changes I made (I tried to document the reasons in the corresponding commit messages)
* It would help if https://hydra.nixos.org/jobset/nixpkgs/glibc-2.33 could be reconfigured to be re-used for glibc-2.34.

Thanks! :)
