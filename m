From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Wed, 21 Sep 2022 16:00:09 +0000
Message-ID: <192041.c1253911780@nixpkgs.nixlore.dev>
In-Reply-To: <192041@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#issuecomment-1253911780
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently an auto-commit mechanism is already built in the maintainer script... which is surprising because I found no documentation for it at all. :P Since most of the messages are redirected and not displayed anyways, I have removed them altogether and instead used stdout exclusively for dumping the JSON for the maintainer script to pick up from.

Interesting. I didn't know about that, seems like a really nice feature. I like that the process of updating this is now entirely automated and documented through the derivation :)
